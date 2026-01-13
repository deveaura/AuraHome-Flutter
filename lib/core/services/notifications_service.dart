import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../features/notifications/data/datasources/notifications_local_datasource.dart';
import '../../features/notifications/data/models/notification_model.dart';
import '../../features/notifications/data/repositories/notifications_repository_impl.dart';
import '../../features/notifications/domain/repositories/notifications_repository.dart';
import '../dependencies/injection_container.dart' as di;
import '../constants/app_preferences.dart';
import '../utilities/logger.dart';
import '../../features/auth/auth.dart';
import '../database/app_database.dart';

/// IMPORTANT: How to send notifications from backend
///
/// This service supports TWO notification approaches:
///
/// **RECOMMENDED: Data-only messages** (for consistent custom styling)
/// - Best for: Custom icons, images, full control over appearance
/// - Handled by: flutter_local_notifications (both foreground & background)
///
/// Backend payload example (Node.js with firebase-admin):
/// ```javascript
/// await admin.messaging().send({
///   token: fcmToken,
///   data: {
///     title: "Notification Title",
///     body: "Notification body text",
///     image: "https://example.com/image.jpg", // Optional
///     route: "/some/route", // Optional for navigation
///   },
///   android: { priority: "high" },
/// });
/// ```
///
/// **ALTERNATIVE: Notification messages** (uses Firebase's native display)
/// - Best for: Testing via Firebase Console, simpler backend setup
/// - Handled by: Firebase automatically in background, flutter_local_notifications in foreground
/// - Note: Uses default icon in background (set in AndroidManifest)
///
/// ```javascript
/// await admin.messaging().send({
///   notification: { title: "Title", body: "Body" },
///   data: { route: "/some/route" }, // Optional data
/// });
/// ```

final _localNotifications = FlutterLocalNotificationsPlugin();
bool _isFlutterLocalNotificationsInitialized = false;

/// Stores last tap for deferred navigation
String? _pendingTapPayload;

/// Track app lifecycle to prevent duplicate notifications
bool _isAppInForeground = true;
DateTime? _lastBackgroundTime;

/// Optional external route handler (set from UI layer)
typedef NotificationRouteHandler = void Function(String route, dynamic args);
NotificationRouteHandler? _routeHandler;

void setNotificationRouteHandler(NotificationRouteHandler handler) {
  _routeHandler = handler;
  _tryProcessPendingNavigation();
}

/// Saves a notification to the local database.
/// Returns true if successful, false if the notification format is invalid.
Future<bool> saveNotificationToDatabase(RemoteMessage message) async {
  try {
    final notificationModel = NotificationModel.fromFirebase(message);
    await notificationModel.insertToDatabase();
    return true;
  } on ArgumentError catch (e) {
    logger.fine('Invalid notification format, skipping storage: $e');
    return false;
  } catch (e, st) {
    logger.warning('Failed to save notification to database', e, st);
    return false;
  }
}

/// Syncs the FCM token to the backend if the user is logged in.
/// This is called on token refresh to keep the server in sync.
Future<void> _syncFcmTokenToBackend(String fcmToken) async {
  try {
    // Check if DI is ready and user is logged in
    if (!di.getIt.isRegistered<GetUser>()) {
      logger.fine('DI not ready, skipping FCM token sync');
      return;
    }

    final user = await di.getIt<GetUser>()();
    if (user == null) {
      logger.fine('No logged-in user, skipping FCM token sync');
      return;
    }

    // User is logged in, update the token on backend
    if (!di.getIt.isRegistered<UpdateFcmToken>()) {
      logger.warning('UpdateFcmToken use case not registered');
      return;
    }

    final result = await di.getIt<UpdateFcmToken>()(fcmToken).run();
    result.fold(
      (failure) => logger.warning('Failed to sync FCM token: $failure'),
      (_) => logger.fine('FCM token synced to backend successfully'),
    );
  } catch (e, st) {
    logger.warning('Error syncing FCM token to backend', e, st);
  }
}

@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  initLogger();

  // Ensure database is available for background operations
  // Only register if not already registered to prevent errors
  if (!di.getIt.isRegistered<AppDatabase>()) {
    try {
      final db = await AppDatabase.create();
      di.getIt.registerSingleton<AppDatabase>(db);
      logger.fine('Database registered in background handler');
    } catch (e, st) {
      logger.severe('Failed to register database in background handler', e, st);
      // Continue without database - notification will still be shown
    }
  }

  // Initialize minimal notification dependencies if not already registered
  if (!di.getIt.isRegistered<NotificationsLocalDataSource>()) {
    try {
      di.getIt.registerLazySingleton<NotificationsLocalDataSource>(
        () => NotificationsLocalDataSourceImpl(di.getIt<AppDatabase>()),
      );
      logger.fine('NotificationsLocalDataSource registered in background');
    } catch (e, st) {
      logger.warning(
        'Failed to register NotificationsLocalDataSource in background',
        e,
        st,
      );
    }
  }

  if (!di.getIt.isRegistered<NotificationsRepository>()) {
    try {
      di.getIt.registerLazySingleton<NotificationsRepository>(
        () => NotificationsRepositoryImpl(
          di.getIt<NotificationsLocalDataSource>(),
        ),
      );
      logger.fine('NotificationsRepository registered in background');
    } catch (e, st) {
      logger.warning(
        'Failed to register NotificationsRepository in background',
        e,
        st,
      );
    }
  }

  // Save notification to database if possible
  try {
    await saveNotificationToDatabase(message);
  } catch (e, st) {
    logger.warning('Failed to save notification in background handler', e, st);
    // Continue to show notification even if database save fails
  }

  // IMPORTANT: If the message has a 'notification' field, Firebase will automatically
  // show it in the background. We should NOT show it again with flutter_local_notifications
  // to prevent duplicate notifications.
  //
  // Only show notification if it's a data-only message (no notification field).
  if (message.notification != null) {
    logger.fine(
      'Background message has notification field - letting Firebase handle it',
    );
    return; // Firebase will show the notification automatically
  }

  // Data-only message - show it with flutter_local_notifications
  if (!_isFlutterLocalNotificationsInitialized) {
    await _setupLocalNotifications();
  }

  // Don't call initCoreDependencies() to avoid creating duplicate database instances.
  // Create a minimal SharedPreferences instance just for this background task.
  final pref = await SharedPreferencesWithCache.create(
    cacheOptions: SharedPreferencesWithCacheOptions(
      allowList: AppPreferences.allowedList.toSet(),
    ),
  );

  await _showNotification(message, pref);
}

/// Android high importance channel
const AndroidNotificationChannel highImportanceChannel =
    AndroidNotificationChannel(
      'high_importance_channel',
      'High Importance Notifications',
      description: 'This channel is used for important notifications.',
      importance: Importance.high,
    );

Future<void> _setupLocalNotifications() async {
  if (_isFlutterLocalNotificationsInitialized) return;

  try {
    final androidImpl = _localNotifications
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();

    // Don't request permissions here - this may be called from background handler
    // where there's no context. Permissions should be requested when NotificationsService.init() is called.
    await androidImpl?.createNotificationChannel(highImportanceChannel);

    final initializationSettingsAndroid = AndroidInitializationSettings(
      '@drawable/ic_stat_aurahome',
    );

    // SIMPLIFIED: No notification categories/actions
    final initializationSettingsIos = DarwinInitializationSettings();

    final initSettings = InitializationSettings(
      android: initializationSettingsAndroid,
      iOS: initializationSettingsIos,
    );

    await _localNotifications.initialize(
      initSettings,
      onDidReceiveNotificationResponse: _onNotificationResponse,
    );

    _isFlutterLocalNotificationsInitialized = true;
  } catch (e, st) {
    logger.severe('Local notification initialization failed', e, st);
  }
}

Future<void> _showNotification(
  RemoteMessage message, [
  SharedPreferencesWithCache? pref,
]) async {
  try {
    if (!_isFlutterLocalNotificationsInitialized) {
      await _setupLocalNotifications();
    }

    final notification = message.notification;
    final title = notification?.title ?? message.data['title'];
    final body = notification?.body ?? message.data['body'];

    if (title == null && body == null) return;

    final details = await _buildNotificationDetails(message);

    final id = DateTime.now().millisecondsSinceEpoch.remainder(1 << 31);

    await _localNotifications.show(
      id,
      title,
      body,
      details,
      payload: message.data.isEmpty ? null : jsonEncode(message.data),
    );
  } catch (e, st) {
    logger.severe('Error showing notification', e, st);
  }
}

Future<NotificationDetails> _buildNotificationDetails(
  RemoteMessage message,
) async {
  // Try to get image from multiple sources
  final imageUrl =
      message.notification?.android?.imageUrl ??
      message.notification?.apple?.imageUrl ??
      message.data['image'] as String?;

  // Download image once and reuse for both platforms if needed
  String? imagePath;
  if (imageUrl != null && imageUrl.isNotEmpty) {
    imagePath = await _downloadAndSaveFile(imageUrl, 'notification_img');
  }

  // Android notification details
  final AndroidNotificationDetails androidDetails;
  if (imagePath != null) {
    final style = BigPictureStyleInformation(
      FilePathAndroidBitmap(imagePath),
      contentTitle: message.notification?.title ?? message.data['title'],
      summaryText: message.notification?.body ?? message.data['body'],
      largeIcon: FilePathAndroidBitmap(imagePath), // Show in collapsed state
      hideExpandedLargeIcon:
          true, // Hide large icon when expanded (shows big picture instead)
    );
    androidDetails = AndroidNotificationDetails(
      highImportanceChannel.id,
      highImportanceChannel.name,
      channelDescription: highImportanceChannel.description,
      importance: Importance.high,
      priority: Priority.high,
      styleInformation: style,
      largeIcon: FilePathAndroidBitmap(
        imagePath,
      ), // Show image in trailing part
      icon: '@drawable/ic_stat_aurahome',
    );
  } else {
    androidDetails = AndroidNotificationDetails(
      highImportanceChannel.id,
      highImportanceChannel.name,
      channelDescription: highImportanceChannel.description,
      importance: Importance.high,
      priority: Priority.high,
      icon: '@drawable/ic_stat_aurahome',
    );
  }

  // iOS notification details
  List<DarwinNotificationAttachment>? attachments;
  if (imagePath != null) {
    attachments = [DarwinNotificationAttachment(imagePath)];
  }

  final iosDetails = DarwinNotificationDetails(
    presentAlert: true,
    presentBadge: true,
    presentSound: true,
    attachments: attachments,
  );

  return NotificationDetails(android: androidDetails, iOS: iosDetails);
}

Future<String?> _downloadAndSaveFile(String url, String baseName) async {
  // Check if Dio is available in DI, otherwise create a temporary instance
  // This handles cases where we're in a background handler before DI is initialized
  final Dio dio;
  if (di.getIt.isRegistered<Dio>()) {
    dio = di.getIt<Dio>();
  } else {
    dio = Dio(); // Temporary instance for background tasks
  }

  try {
    // IMPORTANT: Must use ResponseType.bytes to get binary data
    final response = await dio.get<List<int>>(
      url,
      options: Options(responseType: ResponseType.bytes),
    );

    final bytes = response.data;
    if (bytes == null || bytes.isEmpty) {
      logger.warning('Image download returned empty data ($url)');
      return null;
    }

    // Try to infer extension from headers, else fallback
    String ext = 'jpg';
    final contentType = response.headers['content-type']?.first;
    if (contentType != null) {
      if (contentType.contains('png')) {
        ext = 'png';
      } else if (contentType.contains('gif')) {
        ext = 'gif';
      } else if (contentType.contains('webp')) {
        ext = 'webp';
      } else if (contentType.contains('jpeg') || contentType.contains('jpg')) {
        ext = 'jpg';
      }
    }

    final dir = await getTemporaryDirectory();
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final file = File('${dir.path}/${baseName}_$timestamp.$ext');
    await file.writeAsBytes(bytes, flush: true);
    return file.path;
  } catch (e, st) {
    logger.warning('Image download failed ($url)', e, st);
    return null;
  }
}

void _onNotificationResponse(NotificationResponse response) {
  logger.info('Notification tap: ${response.payload}');
  _pendingTapPayload = response.payload;
  _tryProcessPendingNavigation();
}

void _tryProcessPendingNavigation() {
  if (_pendingTapPayload == null) return;
  try {
    final decoded = jsonDecode(_pendingTapPayload!);
    if (decoded is Map<String, dynamic>) {
      final route = decoded['route'] as String?;
      final args = decoded['args'];
      if (route != null) {
        if (_routeHandler != null) {
          _routeHandler!(route, args);
        } else {
          logger.warning('Route handler not set. Pending navigation: $route');
        }
      }
    } else {
      logger.warning('Notification payload is not a valid Map: $decoded');
    }
  } catch (e) {
    logger.warning('Failed to process navigation payload', e);
  } finally {
    _pendingTapPayload = null;
  }
}

class NotificationsService with WidgetsBindingObserver {
  static final instance = NotificationsService._();
  NotificationsService._();

  late final SharedPreferencesWithCache _pref;
  final messaging = FirebaseMessaging.instance;
  String fcmToken = "";

  static bool _tokenRefreshListenerRegistered = false;

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    switch (state) {
      case AppLifecycleState.resumed:
        // App came to foreground
        _isAppInForeground = true;
        // logger.fine('App resumed to foreground');
        break;
      case AppLifecycleState.paused:
      case AppLifecycleState.inactive:
        // App went to background
        _isAppInForeground = false;
        _lastBackgroundTime = DateTime.now();
        // logger.fine('App went to background');
        break;
      case AppLifecycleState.detached:
      case AppLifecycleState.hidden:
        break;
    }
  }

  static Future<NotificationsService> init() async {
    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

    // Initialize _pref before setting up message handlers
    instance._pref = await SharedPreferencesWithCache.create(
      cacheOptions: SharedPreferencesWithCacheOptions(
        allowList: AppPreferences.allowedList.toSet(),
      ),
    );

    // Disable automatic analytics collection to prevent "analytics library is missing" warning
    await instance.messaging.setAutoInitEnabled(false);
    await instance.messaging.setDeliveryMetricsExportToBigQuery(false);

    await instance._requestPermission();
    // Disable automatic foreground notification display by Firebase
    // We'll handle all notifications manually via flutter_local_notifications
    await instance.messaging.setForegroundNotificationPresentationOptions(
      alert: false, // Don't show alert
      badge: false, // Don't update badge
      sound: false, // Don't play sound
    );

    await _setupLocalNotifications();

    // Request Android notification permissions (Android 13+)
    // This must be done after _setupLocalNotifications when we have proper context
    try {
      final androidImpl = _localNotifications
          .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin
          >();
      await androidImpl?.requestNotificationsPermission();
    } catch (e) {
      logger.warning('requestNotificationsPermission() not supported', e);
    }

    // Register lifecycle observer to track app state
    WidgetsBinding.instance.addObserver(instance);

    await instance._setupMessageHandlers();

    if (!_tokenRefreshListenerRegistered) {
      FirebaseMessaging.instance.onTokenRefresh.listen((newToken) async {
        instance.fcmToken = newToken;
        logger.fine('FCM Token refreshed: $newToken');

        // Update backend with new token if user is logged in
        await _syncFcmTokenToBackend(newToken);
      });
      _tokenRefreshListenerRegistered = true;
    }

    final token = await instance.messaging.getToken();
    if (token == null) {
      logger.severe("ERROR: Failed to retrieve FCM token");
    } else {
      instance.fcmToken = token;
      logger.fine("FCM Token: $token"); // Debug-only, won't log in production
    }

    _tryProcessPendingNavigation();

    return instance;
  }

  Future<void> _requestPermission() async {
    final settings = await messaging.requestPermission(
      alert: true,
      announcement: false,
      badge: true,
      carPlay: false,
      criticalAlert: false,
      provisional: false,
      sound: true,
    );
    logger.info('Permission status: ${settings.authorizationStatus}');
  }

  Future<void> _setupMessageHandlers() async {
    FirebaseMessaging.onMessage.listen((message) {
      // Save notification to database
      saveNotificationToDatabase(message);

      // Only show notification if app is truly in foreground
      // Ignore messages received when returning from background (already handled by background handler)
      if (_isAppInForeground) {
        final timeSinceBackground = _lastBackgroundTime != null
            ? DateTime.now().difference(_lastBackgroundTime!)
            : null;

        // If we just returned from background (< 2 seconds ago), ignore the message
        // as it was likely already shown by the background handler
        if (timeSinceBackground != null && timeSinceBackground.inSeconds < 2) {
          logger.fine('Ignoring queued notification from background');
          return;
        }

        _showNotification(message, _pref);
      }
    }, onError: (e, st) => logger.severe('onMessage error', e, st));

    FirebaseMessaging.onMessageOpenedApp.listen(_handleMessageOpenedApp);

    final initialMessage = await messaging.getInitialMessage();
    if (initialMessage != null) {
      _handleMessageOpenedApp(initialMessage);
    }
  }

  void _handleMessageOpenedApp(RemoteMessage message) {
    logger.info('Handling background/opened message: ${message.data}');

    // Save notification to database
    saveNotificationToDatabase(message);

    if (message.data.isNotEmpty) {
      _pendingTapPayload = jsonEncode(message.data);
      _tryProcessPendingNavigation();
    }
  }

  Future<void> subscribeToTopic(String topic) =>
      messaging.subscribeToTopic(topic);
  Future<void> unsubscribeFromTopic(String topic) =>
      messaging.unsubscribeFromTopic(topic);

  /// Clean up resources
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
  }
}
