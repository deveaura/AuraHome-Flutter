part of 'device_page.dart';

/// Enum representing different sensor reading status levels
enum SensorStatus {
  /// Normal/safe reading - below warning threshold
  normal,

  /// Warning level - between warning and critical thresholds
  warning,

  /// Critical/danger level - above critical threshold
  critical;

  /// Returns the display text for the status badge
  String get displayText {
    switch (this) {
      case SensorStatus.normal:
        return AppStrings.sensorStatusNormal;
      case SensorStatus.warning:
        return AppStrings.sensorStatusWarning;
      case SensorStatus.critical:
        return AppStrings.sensorStatusCritical;
    }
  }

  /// Returns the background color for the status badge
  Color get backgroundColor {
    switch (this) {
      case SensorStatus.normal:
        return AppColors.safeGreenColor;
      case SensorStatus.warning:
        return AppColors.alertAmberColor;
      case SensorStatus.critical:
        return AppColors.signalRedColor;
    }
  }

  /// Returns the text color for the status badge
  Color get textColor {
    switch (this) {
      case SensorStatus.normal:
        return AppColors.safeGreenColor.withValues(alpha: 0.8);
      case SensorStatus.warning:
        return AppColors.alertAmberColor;
      case SensorStatus.critical:
        return AppColors.signalRedColor;
    }
  }

  /// Determines gas sensor status based on PPM reading
  ///
  /// Thresholds:
  /// - Normal: < 50 ppm
  /// - Warning: 50-100 ppm
  /// - Critical: > 100 ppm
  static SensorStatus fromGasReading(double ppm) {
    if (ppm >= 100) {
      return SensorStatus.critical;
    } else if (ppm >= 50) {
      return SensorStatus.warning;
    } else {
      return SensorStatus.normal;
    }
  }

  /// Determines temperature sensor status based on Celsius reading
  ///
  /// Thresholds:
  /// - Normal: < 30°C
  /// - Warning: 30-40°C
  /// - Critical: > 40°C
  static SensorStatus fromTemperatureReading(double celsius) {
    if (celsius >= 40) {
      return SensorStatus.critical;
    } else if (celsius >= 30) {
      return SensorStatus.warning;
    } else {
      return SensorStatus.normal;
    }
  }
}
