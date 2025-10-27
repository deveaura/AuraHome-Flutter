part of 'injection_container.dart';

/// Initializes authentication feature dependencies.
Future<void> _initAuthDependencies() async {
  // Data Sources
  _registerLazySingletonIfAbsent<AuthLocalDataSource>(
    () => AuthLocalDataSourceImpl(getIt()),
  );
  _registerLazySingletonIfAbsent<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(),
  );

  // Repositories
  _registerLazySingletonIfAbsent<AuthRepository>(
    () => AuthRepositoryImpl(local: getIt(), remote: getIt()),
  );

  // Use Cases
  _registerFactoryIfAbsent<GetTokens>(() => GetTokens(getIt()));
  _registerFactoryIfAbsent<LoginUser>(() => LoginUser(getIt()));
  _registerFactoryIfAbsent<LogoutUser>(() => LogoutUser(getIt()));
  _registerFactoryIfAbsent<RefreshTokens>(() => RefreshTokens(getIt()));
  _registerFactoryIfAbsent<RegisterUser>(() => RegisterUser(getIt()));
}
