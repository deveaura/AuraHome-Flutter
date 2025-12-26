part of 'injection_container.dart';

/// Initializes home feature dependencies (devices, weather, etc.).
Future<void> initHomeDependencies() async {
  // Data Sources
  _registerLazySingletonIfAbsent<DevicesRemoteDataSource>(
    () => DevicesRemoteDataSourceImpl(),
  );
  _registerLazySingletonIfAbsent<WeatherRemoteDataSource>(
    () => WeatherRemoteDataSourceImpl(),
  );

  // Repositories
  _registerLazySingletonIfAbsent<DevicesRepository>(
    () => DevicesRepositoryImpl(devicesRemote: getIt()),
  );
  _registerLazySingletonIfAbsent<HomeRepository>(
    () => HomeRepositoryImpl(weatherRemoteDataSource: getIt()),
  );

  // Use Cases
  _registerFactoryIfAbsent<GetDevices>(() => GetDevices(getIt()));
  _registerFactoryIfAbsent<GetWeather>(() => GetWeather(getIt()));
}
