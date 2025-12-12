import '../../../../core/database/app_database.dart';
import '../../domain/entities/app_notification.dart';

extension NotificationRowMapper on NotificationRow {
  /// Convert NotificationRow from database to domain AppNotification entity
  AppNotification toDomain() {
    return AppNotification(
      id: id,
      title: title,
      body: body,
      read: read,
      data: NotificationData(
        deviceToken: deviceToken,
        deviceType: deviceType,
        alertType: alertType,
        value: value,
        threshold: threshold,
      ),
      timestamp: timestamp,
    );
  }
}
