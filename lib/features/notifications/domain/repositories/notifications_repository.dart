import 'package:fpdart/fpdart.dart';

import '../../../../core/error/failure.dart';
import '../entities/app_notification.dart';

abstract class NotificationsRepository {
  /// Watch all notifications reactively
  Stream<List<AppNotification>> watchAllNotifications();

  /// Watch unread notifications reactively
  Stream<List<AppNotification>> watchUnreadNotifications();

  /// Get all notifications
  TaskEither<Failure, List<AppNotification>> getAllNotifications();

  /// Get unread notifications
  TaskEither<Failure, List<AppNotification>> getUnreadNotifications();

  /// Insert a new notification
  TaskEither<Failure, int> insertNotification({
    required String title,
    required String body,
    required String deviceToken,
    required String deviceType,
    required String alertType,
    required String value,
    String? threshold,
  });

  /// Mark notification as read
  TaskEither<Failure, void> markAsRead(int id);

  /// Delete a notification
  TaskEither<Failure, void> deleteNotification(int id);
}
