import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/foundation.dart';

class UserAgentProvider {
  String? _cached;

  /// Returns a cached UA when available; otherwise computes and caches it.
  Future<String> getUserAgent() async {
    if (_cached != null) return _cached!;

    try {
      if (kIsWeb) {
        _cached =
            'Mozilla/5.0 (Web) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/115.0.0.0 Safari/537.36';
        return _cached!;
      }

      final deviceInfo = DeviceInfoPlugin();
      if (Platform.isAndroid) {
        final androidInfo = await deviceInfo.androidInfo;
        final release = androidInfo.version.release;
        final model = (androidInfo.model).replaceAll(RegExp(r'\s+'), ' ');
        _cached =
            'Mozilla/5.0 (Linux; Android $release; $model) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/115.0.0.0 Mobile Safari/537.36';
      } else if (Platform.isIOS) {
        final iosInfo = await deviceInfo.iosInfo;
        final sys = iosInfo.systemVersion;
        final machine = iosInfo.utsname.machine;
        _cached =
            'Mozilla/5.0 (iPhone; CPU iPhone OS $sys like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Mobile/15E148 ($machine)';
      } else {
        _cached =
            'Mozilla/5.0 (Mobile) AppleWebKit/537.36 (KHTML, like Gecko) Mobile Safari/537.36';
      }
    } catch (_) {
      _cached =
          'Mozilla/5.0 (Mobile) AppleWebKit/537.36 (KHTML, like Gecko) Mobile Safari/537.36';
    }
    return _cached!;
  }

  /// Synchronous accessor that returns the cached UA or null if not ready.
  String? get cachedUserAgent => _cached;
}
