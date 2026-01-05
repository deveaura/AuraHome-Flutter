import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:permission_handler/permission_handler.dart';

import '../constants/app_strings.dart';

class PermissionsService {
  PermissionsService._();

  /// Ensures the permissions needed for media playback/recording (media_kit).
  /// Returns true if all required permissions are granted.
  /// If [exitOnFail] is true the app will call SystemNavigator.pop() when a
  /// required permission is denied after request.
  static Future<bool> ensureMediaPermissions({
    BuildContext? context,
    bool exitOnFail = false,
  }) async {
    if (Platform.isAndroid) {
      if (await _isAndroid13OrHigher()) {
        final okVideo = await _requestPermission(
          Permission.videos,
          context: (context?.mounted ?? false) ? context : null,
          exitOnFail: exitOnFail,
        );
        final okAudio = await _requestPermission(
          Permission.audio,
          context: (context?.mounted ?? false) ? context : null,
          exitOnFail: exitOnFail,
        );
        return okVideo && okAudio;
      } else {
        // pre-Android13: storage covers access for media files
        return await _requestPermission(
          Permission.storage,
          context: (context?.mounted ?? false) ? context : null,
          exitOnFail: exitOnFail,
        );
      }
    } else if (Platform.isIOS) {
      // iOS: request media library (photos) and microphone as needed
      final okPhotos = await _requestPermission(
        Permission.photos,
        context: context,
        exitOnFail: exitOnFail,
      );
      final okMic = await _requestPermission(
        Permission.microphone,
        context: (context?.mounted ?? false) ? context : null,
        exitOnFail: exitOnFail,
      );
      return okPhotos && okMic;
    }

    // Other platforms: assume granted
    return true;
  }

  /// Request a single permission with common handling.
  /// Opens app settings if permanently denied. Shows an optional dialog if
  /// [context] is provided and the permission was denied.
  static Future<bool> _requestPermission(
    Permission permission, {
    BuildContext? context,
    bool exitOnFail = false,
    String? friendlyName,
  }) async {
    try {
      final status = await permission.status;

      if (status.isGranted) return true;

      // If permanently denied -> open app settings
      if (status.isPermanentlyDenied) {
        await _showSettingsDialog(
          (context?.mounted ?? false) ? context : null,
          friendlyName ?? _permissionName(permission),
        );
        await openAppSettings();
        if (exitOnFail) SystemNavigator.pop();
        return false;
      }

      // Request
      final result = await permission.request();

      if (result.isGranted) return true;

      if (result.isPermanentlyDenied) {
        await _showSettingsDialog(
          (context?.mounted ?? false) ? context : null,
          friendlyName ?? _permissionName(permission),
        );
        await openAppSettings();
      } else if (result.isDenied) {
        if (context != null && context.mounted) {
          await _showDeniedDialog(
            context,
            friendlyName ?? _permissionName(permission),
          );
        }
      }

      if (!result.isGranted && exitOnFail) SystemNavigator.pop();

      return result.isGranted;
    } catch (e) {
      // If something unexpected happens, treat as not granted
      if (exitOnFail) SystemNavigator.pop();
      return false;
    }
  }

  static Future<void> _showSettingsDialog(
    BuildContext? context,
    String permissionName,
  ) async {
    if (context == null) return;
    try {
      await showDialog<void>(
        context: context,
        barrierDismissible: true,
        builder: (ctx) => AlertDialog(
          title: Text(AppStrings.permissionRequiredTitle),
          content: Text(
            AppStrings.permissionRequiredMessage.replaceFirst(
              '{permissionName}',
              permissionName,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: Text(AppStrings.ok),
            ),
          ],
        ),
      );
    } catch (_) {}
  }

  static Future<void> _showDeniedDialog(
    BuildContext context,
    String permissionName,
  ) async {
    try {
      await showDialog<void>(
        context: context,
        barrierDismissible: true,
        builder: (ctx) => AlertDialog(
          title: Text(AppStrings.permissionDeniedTitle),
          content: Text(
            AppStrings.permissionDeniedMessage.replaceFirst(
              '{permissionName}',
              permissionName,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: Text(AppStrings.ok),
            ),
          ],
        ),
      );
    } catch (_) {}
  }

  static String _permissionName(Permission permission) {
    switch (permission) {
      case Permission.videos:
        return 'Video';
      case Permission.audio:
        return 'Audio';
      case Permission.storage:
        return 'Storage';
      case Permission.photos:
        return 'Photos';
      case Permission.camera:
        return 'Camera';
      case Permission.microphone:
        return 'Microphone';
      case Permission.notification:
        return 'Notifications';
      default:
        return 'Required';
    }
  }

  /// Uses device_info_plus to detect Android SDK version (SDK 33 == Android 13).
  static Future<bool> _isAndroid13OrHigher() async {
    if (!Platform.isAndroid) return false;
    try {
      final deviceInfo = DeviceInfoPlugin();
      final androidInfo = await deviceInfo.androidInfo;
      final sdkInt = androidInfo.version.sdkInt;
      return sdkInt >= 33;
    } catch (_) {}
    return false;
  }

  // Convenience wrappers if you want to request specific permissions elsewhere:
  static Future<bool> requestCamera({
    BuildContext? context,
    bool exitOnFail = false,
  }) => _requestPermission(
    Permission.camera,
    context: context,
    exitOnFail: exitOnFail,
  );

  static Future<bool> requestMicrophone({
    BuildContext? context,
    bool exitOnFail = false,
  }) => _requestPermission(
    Permission.microphone,
    context: context,
    exitOnFail: exitOnFail,
  );

  static Future<bool> requestStorage({
    BuildContext? context,
    bool exitOnFail = false,
  }) => _requestPermission(
    Permission.storage,
    context: context,
    exitOnFail: exitOnFail,
  );

  static Future<bool> requestPhotos({
    BuildContext? context,
    bool exitOnFail = false,
  }) => _requestPermission(
    Permission.photos,
    context: context,
    exitOnFail: exitOnFail,
  );

  static Future<bool> requestNotifications({
    BuildContext? context,
    bool exitOnFail = false,
  }) => _requestPermission(
    Permission.notification,
    context: context,
    exitOnFail: exitOnFail,
  );
}
