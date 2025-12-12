part of 'injection_container.dart';

/// Initializes notifications feature dependencies.
Future<void> initNotificationsDependencies() async {
  // Data Sources
  _registerLazySingletonIfAbsent<NotificationsLocalDataSource>(
    () => NotificationsLocalDataSourceImpl(getIt()),
  );

  // Repositories
  _registerLazySingletonIfAbsent<NotificationsRepository>(
    () => NotificationsRepositoryImpl(getIt()),
  );

  // Use Cases
  _registerFactoryIfAbsent<GetAllNotifications>(
    () => GetAllNotifications(getIt()),
  );

  _registerFactoryIfAbsent<MarkNotificationAsRead>(
    () => MarkNotificationAsRead(getIt()),
  );

  _registerFactoryIfAbsent<DeleteNotification>(
    () => DeleteNotification(getIt()),
  );

  _registerFactoryIfAbsent<InsertNotification>(
    () => InsertNotification(getIt()),
  );
}
