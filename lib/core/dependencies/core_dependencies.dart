part of 'injection_container.dart';

/// Core Dependencies Initialization
Future<void> initCoreDependencies() async {
  registerSingletonIfAbsent<FlutterSecureStorage>(
    const FlutterSecureStorage(
      aOptions: AndroidOptions(encryptedSharedPreferences: true),
    ),
  );

  await _registerSingletonAsyncIfAbsent<SharedPreferencesWithCache>(
    SharedPreferencesWithCache.create(
      cacheOptions: SharedPreferencesWithCacheOptions(
        allowList: AppPreferences.allowedList.toSet(),
      ),
    ),
  );

  await _registerSingletonAsyncIfAbsent<ThemeCubit>(ThemeCubit.init());

  await _initAuthDependencies();

  registerSingletonIfAbsent<SessionCubit>(
    SessionCubit(getTokens: getIt(), getUser: getIt(), logoutUser: getIt()),
  );

  registerSingletonIfAbsent<Dio>(ApiService.initDio());
  getIt<Dio>().interceptors.add(AuthInterceptor.fromGetIt());
  getIt<Dio>().addSentry();

  await _registerSingletonAsyncIfAbsent<AppDatabase>(AppDatabase.create());
  await _registerSingletonAsyncIfAbsent<NotificationsService>(
    NotificationsService.init(),
  );
}
