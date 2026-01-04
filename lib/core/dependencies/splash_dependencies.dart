part of 'injection_container.dart';

Future<void> initSplashDependencies() async {
  // Data Sources
  _registerLazySingletonIfAbsent<SplashRemoteDataSource>(
    () => SplashRemoteDataSourceImpl(),
  );

  // Repositories
  _registerLazySingletonIfAbsent<SplashRepository>(
    () => SplashRepositoryImpl(getIt()),
  );

  // Use Cases
  _registerLazySingletonIfAbsent(() => CheckServerHealth(getIt()));
  _registerLazySingletonIfAbsent(() => GetSubscriptionStatus(getIt()));

  // Cubits
  _registerFactoryIfAbsent<SplashCubit>(
    () =>
        SplashCubit(checkServerHealth: getIt(), getSubscriptionStatus: getIt()),
  );
}
