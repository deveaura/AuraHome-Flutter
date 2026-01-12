import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/notifications_table.dart';

part 'notifications_dao.g.dart';

/// Data Access Object for Notifications
@DriftAccessor(tables: [NotificationsTable])
class NotificationsDao extends DatabaseAccessor<AppDatabase>
    with _$NotificationsDaoMixin {
  NotificationsDao(super.db);

  /// Insert a new notification
  Future<int> insertNotification(NotificationsTableCompanion data) =>
      into(notificationsTable).insert(data);

  /// Get all notifications
  Future<List<NotificationRow>> getAllNotifications() =>
      select(notificationsTable).get();

  /// Get a notification by id
  Future<NotificationRow?> getById(int id) {
    return (select(
      notificationsTable,
    )..where((n) => n.id.equals(id))).getSingleOrNull();
  }

  /// Get unread notifications
  Future<List<NotificationRow>> getUnreadNotifications() {
    return (select(
      notificationsTable,
    )..where((n) => n.read.equals(false))).get();
  }

  /// Mark notification as read
  Future<int> markAsRead(int id) {
    return (update(notificationsTable)..where((n) => n.id.equals(id))).write(
      const NotificationsTableCompanion(read: Value(true)),
    );
  }

  /// Delete a notification
  Future<int> deleteNotification(int id) {
    return (delete(notificationsTable)..where((n) => n.id.equals(id))).go();
  }

  /// Watch all notifications (reactive stream)
  Stream<List<NotificationRow>> watchAllNotifications() =>
      select(notificationsTable).watch();

  /// Watch unread notifications (reactive stream)
  Stream<List<NotificationRow>> watchUnreadNotifications() {
    return (select(
      notificationsTable,
    )..where((n) => n.read.equals(false))).watch();
  }

  /// Clear all notifications
  Future<int> clearAll() => delete(notificationsTable).go();
}
