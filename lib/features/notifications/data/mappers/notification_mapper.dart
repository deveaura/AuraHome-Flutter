import 'dart:convert';

import '../../../../core/database/app_database.dart';
import '../../domain/entities/app_notification.dart';

extension NotificationRowMapper on NotificationRow {
  /// Convert NotificationRow from database to domain AppNotification entity
  AppNotification toDomain() {
    final notificationType = NotificationType.fromString(type);
    NotificationData? notificationData;

    // Parse JSON data based on type
    if (data != null) {
      try {
        final jsonData = jsonDecode(data!) as Map<String, dynamic>;

        notificationData = switch (notificationType) {
          NotificationType.device => NotificationData.device(
            deviceToken: jsonData['device_token'] as String,
            deviceType: jsonData['device_type'] as String,
            alertType: jsonData['alert_type'] as String,
            value: jsonData['value'] as String,
            threshold: jsonData['threshold'] as String?,
          ),
          NotificationType.subscription => NotificationData.subscription(
            subscriptionId: jsonData['subscription_id'] as String,
            planName: jsonData['plan_name'] as String,
            expiresAt: jsonData['expires_at'] as String,
            daysRemaining: jsonData['days_remaining'] as String?,
          ),
          NotificationType.system => const NotificationData.system(),
        };
      } catch (e) {
        // If parsing fails, default to system notification
        notificationData = const NotificationData.system();
      }
    }

    return AppNotification(
      id: id,
      title: title,
      body: body,
      read: read,
      type: notificationType,
      data: notificationData,
      timestamp: timestamp,
    );
  }
}
