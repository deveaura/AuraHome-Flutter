import 'package:flutter/widgets.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// Maps OpenWeatherMap condition IDs to Lucide icons
/// Reference: https://openweathermap.org/weather-conditions
class WeatherIconMapper {
  WeatherIconMapper._();

  /// Get Lucide icon for OWM condition code
  ///
  /// Parameters:
  /// - [conditionId]: OpenWeatherMap condition ID (200-804)
  /// - [iconCode]: OWM icon code (e.g., "10d", "01n") - suffix indicates day (d) or night (n)
  ///
  /// Returns appropriate LucideIcons icon data
  static IconData getIcon(int conditionId, String iconCode) {
    final isDay = iconCode.endsWith('d');

    // Thunderstorm (200-232)
    if (conditionId >= 200 && conditionId < 300) {
      return LucideIcons.cloudLightning;
    }

    // Drizzle (300-321)
    if (conditionId >= 300 && conditionId < 400) {
      return LucideIcons.cloudDrizzle;
    }

    // Rain (500-531)
    if (conditionId >= 500 && conditionId < 600) {
      return LucideIcons.cloudRain;
    }

    // Snow (600-622)
    if (conditionId >= 600 && conditionId < 700) {
      return LucideIcons.cloudSnow;
    }

    // Atmosphere: Mist, Fog, Smoke, etc. (701-781)
    if (conditionId >= 700 && conditionId < 800) {
      return LucideIcons.cloud; // Use cloud as fallback for fog/mist
    }

    // Clear (800)
    if (conditionId == 800) {
      return isDay ? LucideIcons.sun : LucideIcons.moon;
    }

    // Clouds (801-804)
    if (conditionId > 800 && conditionId < 810) {
      // Few/Scattered/Broken clouds (801-803)
      if (conditionId <= 803) {
        return isDay ? LucideIcons.cloudSun : LucideIcons.cloudMoon;
      }
      // Overcast clouds (804)
      return LucideIcons.cloud;
    }

    // Fallback for unknown codes
    return LucideIcons.cloud;
  }

  /// Get descriptive name for icon (for accessibility/debugging)
  static String getIconDescription(int conditionId, String iconCode) {
    final isDay = iconCode.endsWith('d');

    if (conditionId >= 200 && conditionId < 300) return 'Thunderstorm';
    if (conditionId >= 300 && conditionId < 400) return 'Drizzle';
    if (conditionId >= 500 && conditionId < 600) return 'Rain';
    if (conditionId >= 600 && conditionId < 700) return 'Snow';
    if (conditionId >= 700 && conditionId < 800) return 'Fog';
    if (conditionId == 800) {
      return isDay ? 'Clear Sky (Day)' : 'Clear Sky (Night)';
    }
    if (conditionId > 800 && conditionId < 810) {
      if (conditionId <= 803) {
        return isDay ? 'Partly Cloudy (Day)' : 'Partly Cloudy (Night)';
      }
      return 'Overcast';
    }

    return 'Unknown';
  }
}
