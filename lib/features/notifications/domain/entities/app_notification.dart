import 'package:freezed_annotation/freezed_annotation.dart';

part 'app_notification.freezed.dart';

@freezed
abstract class AppNotification with _$AppNotification {
  const factory AppNotification({
    required int id,
    required String title,
    required String body,
    required bool read,
    required NotificationType type,
    NotificationData? data,
    required DateTime timestamp,
  }) = _AppNotification;
}

enum NotificationType {
  device,
  subscription,
  system;

  static NotificationType fromString(String value) {
    return NotificationType.values.firstWhere(
      (type) => type.name == value,
      orElse: () => NotificationType.system,
    );
  }
}

@freezed
abstract class NotificationData with _$NotificationData {
  const factory NotificationData.device({
    required String deviceToken,
    required String deviceType,
    required String alertType,
    required String value,
    String? threshold,
  }) = DeviceData;

  const factory NotificationData.subscription({
    required String subscriptionId,
    required String planName,
    required String expiresAt,
    String? daysRemaining,
  }) = SubscriptionData;

  const factory NotificationData.system() = SystemData;
}
