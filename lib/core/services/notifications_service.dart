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

import '../dependencies/injection_container.dart' as di;
import '../constants/app_preferences.dart';
import '../utilities/logger.dart';

final _localNotifications = FlutterLocalNotificationsPlugin();
bool _isFlutterLocalNotificationsInitialized = false;

/// Stores last tap for deferred navigation
String? _pendingTapPayload;

/// Optional external route handler (set from UI layer)
typedef NotificationRouteHandler = void Function(String route, dynamic args);
NotificationRouteHandler? _routeHandler;

void setNotificationRouteHandler(NotificationRouteHandler handler) {
  _routeHandler = handler;
  _tryProcessPendingNavigation();
}

@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  await di.initCoreDependencies();

  if (!_isFlutterLocalNotificationsInitialized) {
    await _setupLocalNotifications();
  }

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

    // Android 13+ only; may throw on older versions
    try {
      await androidImpl?.requestNotificationsPermission();
    } catch (e) {
      logger.warning('requestNotificationsPermission() not supported', e);
    }
    await androidImpl?.createNotificationChannel(highImportanceChannel);

    final initializationSettingsAndroid = AndroidInitializationSettings(
      '@drawable/ic_stat_azer',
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
  final imageUrl = message.data['image'] as String?;
  AndroidNotificationDetails androidDetails;

  String? bigImagePath;
  if (imageUrl != null && imageUrl.isNotEmpty) {
    bigImagePath = await _downloadAndSaveFile(
      imageUrl,
      'notification_img_android',
    );
  }

  if (bigImagePath != null) {
    final style = BigPictureStyleInformation(
      FilePathAndroidBitmap(bigImagePath),
      contentTitle: message.notification?.title ?? message.data['title'],
      summaryText: message.notification?.body ?? message.data['body'],
    );
    androidDetails = AndroidNotificationDetails(
      highImportanceChannel.id,
      highImportanceChannel.name,
      channelDescription: highImportanceChannel.description,
      importance: Importance.high,
      priority: Priority.high,
      styleInformation: style,
      icon: '@drawable/ic_stat_azer',
    );
  } else {
    androidDetails = AndroidNotificationDetails(
      highImportanceChannel.id,
      highImportanceChannel.name,
      channelDescription: highImportanceChannel.description,
      importance: Importance.high,
      priority: Priority.high,
      icon: '@drawable/ic_stat_azer',
    );
  }

  List<DarwinNotificationAttachment>? attachments;
  if (imageUrl != null && imageUrl.isNotEmpty) {
    final iosPath = await _downloadAndSaveFile(
      imageUrl,
      'notification_img_ios',
    );
    if (iosPath != null) {
      attachments = [DarwinNotificationAttachment(iosPath)];
    }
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
  final dio = di.getIt<Dio>();
  try {
    final response = await dio.get<List<int>>(url);
    final bytes = response.data;
    if (bytes == null || bytes.isEmpty) return null;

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
      } else if (contentType.contains('jpeg')) {
        ext = 'jpg';
      }
    }

    final dir = await getTemporaryDirectory();
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final file = File('${dir.path}/${baseName}_$timestamp.$ext');
    await file.writeAsBytes(bytes, flush: true);
    return file.path;
  } catch (e) {
    logger.warning('Image download failed ($url)', e);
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

class NotificationsService {
  static final instance = NotificationsService._();
  NotificationsService._();

  late final SharedPreferencesWithCache _pref;
  final messaging = FirebaseMessaging.instance;
  String fcmToken = "";

  static bool _tokenRefreshListenerRegistered = false;

  static Future<NotificationsService> init() async {
    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

    await instance._requestPermission();

    await instance.messaging.setForegroundNotificationPresentationOptions(
      alert: true,
      badge: true,
      sound: true,
    );

    await _setupLocalNotifications();
    await instance._setupMessageHandlers();

    if (!_tokenRefreshListenerRegistered) {
      FirebaseMessaging.instance.onTokenRefresh.listen((newToken) {
        instance.fcmToken = newToken;
        logger.fine(
          'FCM Token refreshed: $newToken',
        ); // Debug-only, won't log in production
        // Persist / sync with backend here.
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
    FirebaseMessaging.onMessage.listen(
      (message) => _showNotification(message, _pref),
      onError: (e, st) => logger.severe('onMessage error', e, st),
    );

    FirebaseMessaging.onMessageOpenedApp.listen(_handleMessageOpenedApp);

    final initialMessage = await messaging.getInitialMessage();
    if (initialMessage != null) {
      _handleMessageOpenedApp(initialMessage);
    }
  }

  void _handleMessageOpenedApp(RemoteMessage message) {
    logger.info('Handling background/opened message: ${message.data}');
    if (message.data.isNotEmpty) {
      _pendingTapPayload = jsonEncode(message.data);
      _tryProcessPendingNavigation();
    }
  }

  Future<void> subscribeToTopic(String topic) =>
      messaging.subscribeToTopic(topic);
  Future<void> unsubscribeFromTopic(String topic) =>
      messaging.unsubscribeFromTopic(topic);
}
