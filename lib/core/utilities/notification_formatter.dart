import 'package:flutter/material.dart';
import 'package:aurahome/core/constants/app_strings.dart';

/// Configuration for alert type badges
class AlertTypeConfig {
  final String label;
  final Color color;
  final IconData icon;

  const AlertTypeConfig({
    required this.label,
    required this.color,
    required this.icon,
  });
}

/// Get alert type configuration based on alert type
AlertTypeConfig getAlertTypeConfig(String alertType) {
  final type = alertType.toLowerCase();

  if (type.contains('gas')) {
    return AlertTypeConfig(
      label: AppStrings.alertGas,
      color: Color(0xFFFF4444),
      icon: Icons.warning_amber_rounded,
    );
  } else if (type.contains('temp')) {
    return AlertTypeConfig(
      label: AppStrings.alertTemperature,
      color: Color(0xFFFF6B35),
      icon: Icons.thermostat_rounded,
    );
  } else if (type.contains('door')) {
    return AlertTypeConfig(
      label: AppStrings.alertDoor,
      color: Color(0xFF4A90E2),
      icon: Icons.door_front_door_rounded,
    );
  } else if (type.contains('face')) {
    return AlertTypeConfig(
      label: AppStrings.alertFaceRecognition,
      color: Color(0xFF9B59B6),
      icon: Icons.face_rounded,
    );
  } else if (type.contains('threat')) {
    return AlertTypeConfig(
      label: AppStrings.alertThreat,
      color: Color(0xFFE74C3C),
      icon: Icons.shield_rounded,
    );
  } else if (type.contains('emergency')) {
    return AlertTypeConfig(
      label: AppStrings.emergency,
      color: Color(0xFFDC143C),
      icon: Icons.emergency_rounded,
    );
  } else if (type.contains('motion') || type.contains('movement')) {
    return AlertTypeConfig(
      label: AppStrings.alertMotion,
      color: Color(0xFF3498DB),
      icon: Icons.sensors_rounded,
    );
  } else {
    return AlertTypeConfig(
      label: AppStrings.alertGeneral,
      color: Color(0xFF95A5A6),
      icon: Icons.notifications_rounded,
    );
  }
}

/// Format notification value for display
String formatNotificationValue(
  String value,
  String alertType,
  String? threshold,
) {
  final type = alertType.toLowerCase();

  if (type.contains('gas')) {
    return '$value ${AppStrings.ppm}';
  } else if (type.contains('temp')) {
    return '$value${AppStrings.degreeSymbol}';
  } else if (type.contains('door')) {
    if (value.toLowerCase() == 'locked') {
      return AppStrings.notificationLocked;
    } else if (value.toLowerCase() == 'unlocked') {
      return AppStrings.notificationUnlocked;
    }
  } else if (type.contains('face')) {
    if (value.toLowerCase().contains('real_face')) {
      return AppStrings.notificationFaceReal;
    } else if (value.toLowerCase().contains('unknown')) {
      return AppStrings.notificationFaceUnknown;
    } else if (value.toLowerCase().contains('spoof')) {
      return AppStrings.notificationFaceSpoof;
    }
  } else if (type.contains('threat')) {
    if (value.toLowerCase().contains('gun_masked')) {
      return AppStrings.notificationArmedMasked;
    } else if (value.toLowerCase().contains('gun')) {
      return AppStrings.notificationArmed;
    } else if (value.toLowerCase().contains('masked')) {
      return AppStrings.notificationMasked;
    } else if (value.toLowerCase().contains('movement')) {
      return AppStrings.notificationMovementDetected;
    }
  } else if (type.contains('emergency')) {
    final v = value.toLowerCase();
    if (v == 'fear') {
      return AppStrings.notificationFear;
    } else if (v == 'disgust') {
      return AppStrings.notificationEmotionDisgust;
    } else if (v == 'neutral') {
      return AppStrings.notificationEmotionNeutral;
    } else if (v == 'sad') {
      return AppStrings.notificationEmotionSad;
    } else if (v == 'happy') {
      return AppStrings.notificationEmotionHappy;
    } else if (v == 'angry') {
      return AppStrings.notificationEmotionAngry;
    } else if (v == 'surprise') {
      return AppStrings.notificationEmotionSurprise;
    } else {
      return AppStrings.notificationEmergency;
    }
  }

  return value;
}

/// Get severity level based on alert type and value
String getSeverityLevel(String alertType, String value, String? threshold) {
  final type = alertType.toLowerCase();

  if (type.contains('emergency') || type.contains('threat')) {
    return AppStrings.severityCritical;
  }

  if (type.contains('gas') || type.contains('temp')) {
    if (threshold != null) {
      final numValue = double.tryParse(value);
      final numThreshold = double.tryParse(threshold);
      if (numValue != null && numThreshold != null && numValue > numThreshold) {
        return AppStrings.severityHigh;
      }
    }
    return AppStrings.severityMedium;
  }

  if (type.contains('face') && value.toLowerCase().contains('spoof')) {
    return AppStrings.severityHigh;
  }

  if (type.contains('door') && value.toLowerCase() == 'unlocked') {
    return AppStrings.severityMedium;
  }

  return AppStrings.severityLow;
}

/// Get severity color
Color getSeverityColor(String severity) {
  if (severity == AppStrings.severityCritical) {
    return const Color(0xFFDC143C);
  } else if (severity == AppStrings.severityHigh) {
    return const Color(0xFFFF4444);
  } else if (severity == AppStrings.severityMedium) {
    return const Color(0xFFFFA726);
  } else if (severity == AppStrings.severityLow) {
    return const Color(0xFF66BB6A);
  } else {
    return const Color(0xFF95A5A6);
  }
}
