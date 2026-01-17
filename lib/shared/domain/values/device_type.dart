import 'package:flutter/widgets.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:easy_localization/easy_localization.dart';

enum DeviceType {
  dlp(
    name: 'DLP',
    fullNameKey: 'deviceTypeDLP',
    color: Color(0xFFFFD745),
    icon: LucideIcons.lock,
  ),
  dgp(
    name: 'DGP',
    fullNameKey: 'deviceTypeDGP',
    color: Color(0xFF73FFF8),
    icon: LucideIcons.shield,
  ),
  tep(
    name: 'TEP',
    fullNameKey: 'deviceTypeTEP',
    color: Color(0xFFFF7C7C),
    icon: LucideIcons.siren,
  ),
  gtp(
    name: 'GTP',
    fullNameKey: 'deviceTypeGTP',
    color: Color(0xFFFF9A54),
    icon: LucideIcons.thermometer,
  );

  final String name;
  final String fullNameKey; // compile-time constant
  final Color color;
  final IconData icon;

  const DeviceType({
    required this.name,
    required this.fullNameKey,
    required this.color,
    required this.icon,
  });

  /// Localized display name (runtime)
  String get fullName => fullNameKey.tr();

  /// Parse device type from string name (case-insensitive)
  /// Returns null if the string doesn't match any device type
  static DeviceType? fromString(String value) {
    final upperValue = value.toUpperCase();
    for (final type in DeviceType.values) {
      if (type.name.toUpperCase() == upperValue) {
        return type;
      }
    }
    return null;
  }

  T when<T>({
    required T Function() dlp,
    required T Function() dgp,
    required T Function() tep,
    required T Function() gtp,
  }) {
    switch (this) {
      case DeviceType.dlp:
        return dlp();
      case DeviceType.dgp:
        return dgp();
      case DeviceType.tep:
        return tep();
      case DeviceType.gtp:
        return gtp();
    }
  }
}
