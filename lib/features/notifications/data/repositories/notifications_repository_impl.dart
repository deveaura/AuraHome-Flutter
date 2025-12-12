import 'package:drift/drift.dart';
import 'package:fpdart/fpdart.dart';

import '../../../../core/database/app_database.dart';
import '../../../../core/error/failure.dart';
import '../../domain/entities/app_notification.dart';
import '../../domain/repositories/notifications_repository.dart';
import '../datasources/notifications_local_datasource.dart';
import '../mappers/notification_mapper.dart';

class NotificationsRepositoryImpl implements NotificationsRepository {
  final NotificationsLocalDataSource _localDataSource;

  NotificationsRepositoryImpl(this._localDataSource);

  @override
  Stream<List<AppNotification>> watchAllNotifications() {
    return _localDataSource.watchAllNotifications().map(
      (rows) => rows.map((row) => row.toDomain()).toList(),
    );
  }

  @override
  Stream<List<AppNotification>> watchUnreadNotifications() {
    return _localDataSource.watchUnreadNotifications().map(
      (rows) => rows.map((row) => row.toDomain()).toList(),
    );
  }

  @override
  TaskEither<Failure, List<AppNotification>> getAllNotifications() {
    return TaskEither.tryCatch(() async {
      final rows = await _localDataSource.getAllNotifications();
      return rows.map((row) => row.toDomain()).toList();
    }, (error, stackTrace) => Failure.handleError(error));
  }

  @override
  TaskEither<Failure, List<AppNotification>> getUnreadNotifications() {
    return TaskEither.tryCatch(() async {
      final rows = await _localDataSource.getUnreadNotifications();
      return rows.map((row) => row.toDomain()).toList();
    }, (error, stackTrace) => Failure.handleError(error));
  }

  @override
  TaskEither<Failure, int> insertNotification({
    required String title,
    required String body,
    required String deviceToken,
    required String deviceType,
    required String alertType,
    required String value,
    String? threshold,
  }) {
    return TaskEither.tryCatch(() async {
      final companion = NotificationsTableCompanion.insert(
        title: title,
        body: body,
        deviceToken: deviceToken,
        deviceType: deviceType,
        alertType: alertType,
        value: value,
        threshold: threshold != null ? Value(threshold) : const Value.absent(),
        timestamp: DateTime.now(),
      );
      return await _localDataSource.insertNotification(companion);
    }, (error, stackTrace) => Failure.handleError(error));
  }

  @override
  TaskEither<Failure, void> markAsRead(int id) {
    return TaskEither.tryCatch(() async {
      await _localDataSource.markAsRead(id);
    }, (error, stackTrace) => Failure.handleError(error));
  }

  @override
  TaskEither<Failure, void> deleteNotification(int id) {
    return TaskEither.tryCatch(() async {
      await _localDataSource.deleteNotification(id);
    }, (error, stackTrace) => Failure.handleError(error));
  }
}
