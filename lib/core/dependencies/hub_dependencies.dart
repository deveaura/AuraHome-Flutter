part of 'injection_container.dart';

/// Initializes hub feature dependencies (weather, etc.).
Future<void> initHubDependencies() async {
  // Data Sources
  _registerLazySingletonIfAbsent<WeatherRemoteDataSource>(
    () => WeatherRemoteDataSourceImpl(),
  );

  // Repositories
  _registerLazySingletonIfAbsent<HubRepository>(
    () => HubRepositoryImpl(weatherRemoteDataSource: getIt()),
  );

  // Use Cases
  _registerLazySingletonIfAbsent<GetWeather>(() => GetWeather(getIt()));

  // Cubits
  _registerFactoryIfAbsent<HubCubit>(() => HubCubit(getWeather: getIt()));
}
