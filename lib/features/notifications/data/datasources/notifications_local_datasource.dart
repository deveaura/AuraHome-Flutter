import '../../../../core/database/app_database.dart';

abstract class NotificationsLocalDataSource {
  /// Watch all notifications reactively
  Stream<List<NotificationRow>> watchAllNotifications();

  /// Get all notifications once
  Future<List<NotificationRow>> getAllNotifications();

  /// Insert a new notification
  Future<int> insertNotification(NotificationsTableCompanion notification);

  /// Mark notification as read
  Future<int> markAsRead(int id);

  /// Delete a notification
  Future<int> deleteNotification(int id);

  /// Get unread notifications
  Future<List<NotificationRow>> getUnreadNotifications();

  /// Watch unread notifications
  Stream<List<NotificationRow>> watchUnreadNotifications();
}

class NotificationsLocalDataSourceImpl implements NotificationsLocalDataSource {
  final AppDatabase _database;

  NotificationsLocalDataSourceImpl(this._database);

  @override
  Stream<List<NotificationRow>> watchAllNotifications() {
    return _database.notificationsDao.watchAllNotifications();
  }

  @override
  Future<List<NotificationRow>> getAllNotifications() {
    return _database.notificationsDao.getAllNotifications();
  }

  @override
  Future<int> insertNotification(NotificationsTableCompanion notification) {
    return _database.notificationsDao.insertNotification(notification);
  }

  @override
  Future<int> markAsRead(int id) {
    return _database.notificationsDao.markAsRead(id);
  }

  @override
  Future<int> deleteNotification(int id) {
    return _database.notificationsDao.deleteNotification(id);
  }

  @override
  Future<List<NotificationRow>> getUnreadNotifications() {
    return _database.notificationsDao.getUnreadNotifications();
  }

  @override
  Stream<List<NotificationRow>> watchUnreadNotifications() {
    return _database.notificationsDao.watchUnreadNotifications();
  }
}
