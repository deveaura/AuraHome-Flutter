import 'dart:ui';

/// A class that holds the color constants used in the app.
/// These colors are defined using their hexadecimal values.
/// The color names are based on https://chir.ag/projects/name-that-color/ tool
/// color naming system.
class AppColors {
  // Core Brand Colors

  /// Primary brand color, headers, secure UI element
  static const deepNavyColor = Color(0xFF0A344D);

  /// Secondary brand color, interactive elements, status indicators, accents
  static const secureCyanColor = Color(0xFF00D4D4);

  /// Backgrounds, cards, light surfaces
  static const cloudWhiteColor = Color(0xFFF7F9FB);

  /// Body text, dark UI elements, high contrast
  static const midnightColor = Color(0xFF0D1B2A);

  /// Pure white for high-contrast text/icons
  static const whiteColor = Color(0xFFFFFFFF);

  /// Pure black for high-contrast text/icons
  static const blackColor = Color(0xFF000000);

  // Accent & Status Colors

  /// Info states, verification, trusted connections
  static const trustTealColor = Color(0xFF1B6B93);

  /// Warnings, attention states, notifications
  static const alertAmberColor = Color(0xFFFFB84D);

  /// Success states, confirmations
  static const safeGreenColor = Color(0xFF52B788);

  /// Alerts, critical notifications, errors
  static const signalRedColor = Color(0xFFEF476F);
}
