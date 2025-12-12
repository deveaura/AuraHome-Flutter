import 'package:flutter/material.dart';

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
    return const AlertTypeConfig(
      label: 'تسرب غاز',
      color: Color(0xFFFF4444),
      icon: Icons.warning_amber_rounded,
    );
  } else if (type.contains('temp')) {
    return const AlertTypeConfig(
      label: 'حرارة',
      color: Color(0xFFFF6B35),
      icon: Icons.thermostat_rounded,
    );
  } else if (type.contains('door')) {
    return const AlertTypeConfig(
      label: 'باب',
      color: Color(0xFF4A90E2),
      icon: Icons.door_front_door_rounded,
    );
  } else if (type.contains('face')) {
    return const AlertTypeConfig(
      label: 'تعرف على الوجه',
      color: Color(0xFF9B59B6),
      icon: Icons.face_rounded,
    );
  } else if (type.contains('threat')) {
    return const AlertTypeConfig(
      label: 'تهديد',
      color: Color(0xFFE74C3C),
      icon: Icons.shield_rounded,
    );
  } else if (type.contains('emergency')) {
    return const AlertTypeConfig(
      label: 'طوارئ',
      color: Color(0xFFDC143C),
      icon: Icons.emergency_rounded,
    );
  } else if (type.contains('motion') || type.contains('movement')) {
    return const AlertTypeConfig(
      label: 'حركة',
      color: Color(0xFF3498DB),
      icon: Icons.sensors_rounded,
    );
  } else {
    return const AlertTypeConfig(
      label: 'عام',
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
    return '$value ppm';
  } else if (type.contains('temp')) {
    return '$value°';
  } else if (type.contains('door')) {
    if (value.toLowerCase() == 'locked') {
      return 'مقفل 🔒';
    } else if (value.toLowerCase() == 'unlocked') {
      return 'مفتوح 🔓';
    }
  } else if (type.contains('face')) {
    if (value.toLowerCase().contains('real_face')) {
      return 'وجه حقيقي ✓';
    } else if (value.toLowerCase().contains('unknown')) {
      return 'وجه غير معروف ⚠️';
    } else if (value.toLowerCase().contains('spoof')) {
      return 'وجه مزيف ✗';
    }
  } else if (type.contains('threat')) {
    if (value.toLowerCase().contains('gun_masked')) {
      return 'مسلح وملثم 🔫😷';
    } else if (value.toLowerCase().contains('gun')) {
      return 'مسلح 🔫';
    } else if (value.toLowerCase().contains('masked')) {
      return 'ملثم 😷';
    } else if (value.toLowerCase().contains('movement')) {
      return 'حركة مكتشفة 👁️';
    }
  } else if (type.contains('emergency')) {
    if (value.toLowerCase() == 'fear') {
      return 'خوف 😰';
    } else {
      return 'طوارئ 🚨';
    }
  }

  return value;
}

/// Get severity level based on alert type and value
String getSeverityLevel(String alertType, String value, String? threshold) {
  final type = alertType.toLowerCase();

  if (type.contains('emergency') || type.contains('threat')) {
    return 'حرج';
  }

  if (type.contains('gas') || type.contains('temp')) {
    if (threshold != null) {
      final numValue = double.tryParse(value);
      final numThreshold = double.tryParse(threshold);
      if (numValue != null && numThreshold != null && numValue > numThreshold) {
        return 'عالي';
      }
    }
    return 'متوسط';
  }

  if (type.contains('face') && value.toLowerCase().contains('spoof')) {
    return 'عالي';
  }

  if (type.contains('door') && value.toLowerCase() == 'unlocked') {
    return 'متوسط';
  }

  return 'منخفض';
}

/// Get severity color
Color getSeverityColor(String severity) {
  switch (severity) {
    case 'حرج':
      return const Color(0xFFDC143C);
    case 'عالي':
      return const Color(0xFFFF4444);
    case 'متوسط':
      return const Color(0xFFFFA726);
    case 'منخفض':
      return const Color(0xFF66BB6A);
    default:
      return const Color(0xFF95A5A6);
  }
}
