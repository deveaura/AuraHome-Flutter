part of 'injection_container.dart';

Future<void> initSubscriptionDependencies() async {
  // Data Sources
  _registerLazySingletonIfAbsent<SubscriptionRemoteDataSource>(
    () => SubscriptionRemoteDataSourceImpl(),
  );

  // Repositories
  _registerLazySingletonIfAbsent<SubscriptionRepository>(
    () => SubscriptionRepositoryImpl(getIt()),
  );

  // Use Cases
  _registerLazySingletonIfAbsent(() => GetAvailablePlans(getIt()));
  _registerLazySingletonIfAbsent(() => GetCurrentSubscription(getIt()));
  _registerLazySingletonIfAbsent(() => GetSubscriptionStatus(getIt()));
  _registerLazySingletonIfAbsent(() => GetSubscriptionHistory(getIt()));
  _registerLazySingletonIfAbsent(() => CancelSubscription(getIt()));
  _registerLazySingletonIfAbsent(() => CheckDeviceLimit(getIt()));

  // Cubits
  _registerFactoryIfAbsent<SubscriptionCubit>(
    () => SubscriptionCubit(
      getAvailablePlans: getIt(),
      getSubscriptionHistory: getIt(),
      cancelSubscription: getIt(),
      checkDeviceLimit: getIt(),
      getCurrentSubscription: getIt(),
    ),
  );
}
