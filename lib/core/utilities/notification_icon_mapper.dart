import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// Configuration for notification icons and colors based on alert type
class NotificationIconConfig {
  final IconData icon;
  final Color backgroundColor;

  const NotificationIconConfig({
    required this.icon,
    required this.backgroundColor,
  });
}

/// Maps notification alert types to appropriate icons and background colors
/// based on the Figma design specifications
NotificationIconConfig getNotificationIcon(String deviceType) {
  if (deviceType == 'DLP') {
    return const NotificationIconConfig(
      icon: LucideIcons.lock,
      backgroundColor: Color(0xFFFFD745),
    );
  } else if (deviceType == ('DGP')) {
    return const NotificationIconConfig(
      icon: LucideIcons.shield,
      backgroundColor: Color(0xFF73FFF8),
    );
  } else if (deviceType == 'TEP') {
    return const NotificationIconConfig(
      icon: LucideIcons.siren,
      backgroundColor: Color(0xFFFF7C7C),
    );
  } else if (deviceType == 'GTP') {
    return const NotificationIconConfig(
      icon: LucideIcons.siren,
      backgroundColor: Color(0xFFFF9A54),
    );
  }

  // Default fallback (bell icon with neutral color)
  return const NotificationIconConfig(
    icon: LucideIcons.bell,
    backgroundColor: Color(0xFFE5E5E5), // Neutral gray
  );
}
