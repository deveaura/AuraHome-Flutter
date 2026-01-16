part of 'injection_container.dart';

/// Core Dependencies Initialization
Future<void> initCoreDependencies() async {
  _registerSingletonIfAbsent<FlutterSecureStorage>(
    const FlutterSecureStorage(),
  );

  await _registerSingletonAsyncIfAbsent<SharedPreferencesWithCache>(
    SharedPreferencesWithCache.create(
      cacheOptions: const SharedPreferencesWithCacheOptions(),
    ),
  );

  await _registerSingletonAsyncIfAbsent<ThemeCubit>(ThemeCubit.init());

  // AppDatabase must be registered before auth dependencies
  await _registerSingletonAsyncIfAbsent<AppDatabase>(AppDatabase.create());

  // Auth dependencies must be initialized before Dio (AuthInterceptor needs GetTokens)
  _initAuthDependencies();

  _registerSingletonIfAbsent<Dio>(ApiService.initDio());
  getIt<Dio>().interceptors.add(AuthInterceptor.fromGetIt());
  // getIt<Dio>().interceptors.add(
  //   PrettyDioLogger(
  //     requestHeader: false,
  //     requestBody: false,
  //     responseBody: true,
  //     responseHeader: false,
  //     error: true,
  //     compact: true,
  //     maxWidth: 90,
  //     enabled: kDebugMode,
  //     filter: (options, args) {
  //       // don't print requests with uris containing '/posts'
  //       if (options.path.contains('/posts')) {
  //         return false;
  //       }
  //       // don't print responses with unit8 list data
  //       return !args.isResponse || !args.hasUint8ListData;
  //     },
  //   ),
  // );
  getIt<Dio>().addSentry();

  _registerSingletonIfAbsent<SessionCubit>(
    SessionCubit(
      getTokens: getIt(),
      getUser: getIt(),
      logoutUser: getIt(),
      updateCachedUserSubscriptionStatus: getIt(),
    ),
  );
  await _registerSingletonAsyncIfAbsent<NotificationsService>(
    NotificationsService.init(),
  );
}
