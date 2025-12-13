part of 'injection_container.dart';

/// Initializes home feature dependencies (devices, weather, etc.).
Future<void> initHomeDependencies() async {
  // Data Sources
  _registerLazySingletonIfAbsent<DevicesRemoteDataSource>(
    () => DevicesRemoteDataSourceImpl(),
  );

  // Repositories
  _registerLazySingletonIfAbsent<DevicesRepository>(
    () => DevicesRepositoryImpl(devicesRemote: getIt()),
  );

  // Use Cases
  _registerFactoryIfAbsent<GetDevices>(() => GetDevices(getIt()));
}
