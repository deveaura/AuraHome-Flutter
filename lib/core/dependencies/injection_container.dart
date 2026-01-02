import 'package:get_it/get_it.dart';
import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:sentry_dio/sentry_dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../shared/presentation/cubit/session/session_cubit.dart';
import '../database/app_database.dart';
import '../network/auth_interceptor.dart';
import '../services/api_service.dart';
import '../services/notifications_service.dart';
import '../../features/auth/auth.dart';
import '../../features/notifications/data/datasources/notifications_local_datasource.dart';
import '../../features/notifications/data/repositories/notifications_repository_impl.dart';
import '../../features/notifications/domain/repositories/notifications_repository.dart';
import '../../features/notifications/domain/usecases/delete_notification.dart';
import '../../features/notifications/domain/usecases/get_all_notifications.dart';
import '../../features/notifications/domain/usecases/insert_notification.dart';
import '../../features/notifications/domain/usecases/mark_notification_as_read.dart';
// Home feature
import '../../features/home/data/datasources/devices_remote_datasource.dart';
import '../../features/home/data/repositories/devices_repository_impl.dart';
import '../../features/home/domain/repositories/devices_repository.dart';
import '../../features/home/domain/usecases/get_devices.dart';
// Hub feature
import '../../features/hub/data/datasources/weather_remote_datasource.dart';
import '../../features/hub/data/repositories/hub_repository_impl.dart';
import '../../features/hub/domain/repositories/hub_repository.dart';
import '../../features/hub/domain/usecases/get_weather.dart';
import '../../features/hub/presentation/cubit/hub_cubit.dart';
// Device feature
import '../../features/device/data/datasources/device_mqtt_datasource.dart';
import '../../features/device/data/datasources/device_remote_datasource.dart';
import '../../features/device/data/repositories/device_repository_impl.dart';
import '../../features/device/domain/repositories/device_repository.dart';
import '../../features/device/domain/usecases/connect_to_mqtt.dart';
import '../../features/device/domain/usecases/disconnect_from_mqtt.dart';
import '../../features/device/domain/usecases/publish_control_command.dart';
import '../../features/device/domain/usecases/subscribe_to_sensor.dart';
import '../../features/device/domain/usecases/update_device_location.dart';
import '../../features/device/presentation/cubit/device_cubit.dart';
import '../../shared/presentation/cubit/theme/theme_cubit.dart';

part 'auth_dependencies.dart';
part 'core_dependencies.dart';
part 'notifications_dependencies.dart';
part 'home_dependencies.dart';
part 'hub_dependencies.dart';
part 'device_dependencies.dart';

/// global getIt
final getIt = GetIt.instance;

/// Helper registration functions to centralize idempotent guards.
void _registerSingletonIfAbsent<T extends Object>(T instance) {
  if (!getIt.isRegistered<T>()) {
    getIt.registerSingleton<T>(instance);
  }
}

/// Helper registration functions to centralize idempotent guards.
Future<void> _registerSingletonAsyncIfAbsent<T extends Object>(
  Future<T> instanceFuture,
) async {
  if (!getIt.isRegistered<T>()) {
    final instance = await instanceFuture;
    getIt.registerSingleton<T>(instance);
  }
}

/// Helper registration functions to centralize idempotent guards.
void _registerLazySingletonIfAbsent<T extends Object>(
  T Function() factoryFunc,
) {
  if (!getIt.isRegistered<T>()) {
    getIt.registerLazySingleton<T>(factoryFunc);
  }
}

/// Helper registration functions to centralize idempotent guards.
void _registerFactoryIfAbsent<T extends Object>(T Function() factoryFunc) {
  if (!getIt.isRegistered<T>()) {
    getIt.registerFactory<T>(factoryFunc);
  }
}

/// Resets and re-initializes the injection container.
Future<void> resetInjectionContainer() async {
  await getIt.reset(dispose: true);
  await init();
}

/// Initializes the injection container with all dependencies.
Future<void> init() async {
  // Core Dependencies
  await initCoreDependencies();

  // Notifications Dependencies
  await initNotificationsDependencies();

  // Home feature dependencies
  await initHomeDependencies();

  // Hub feature dependencies
  await initHubDependencies();

  // Device feature dependencies
  await initDeviceDependencies();
}
