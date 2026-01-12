part of 'injection_container.dart';

/// Initializes authentication feature dependencies.
void _initAuthDependencies() {
  // Data Sources
  _registerLazySingletonIfAbsent<AuthLocalDataSource>(
    () => AuthLocalDataSourceImpl(getIt()),
  );
  _registerLazySingletonIfAbsent<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(),
  );

  // Repositories
  _registerLazySingletonIfAbsent<AuthRepository>(
    () =>
        AuthRepositoryImpl(local: getIt(), remote: getIt(), database: getIt()),
  );

  // Use Cases
  _registerFactoryIfAbsent<GetTokens>(() => GetTokens(getIt()));
  _registerFactoryIfAbsent<GetUser>(() => GetUser(getIt()));
  _registerFactoryIfAbsent<LoginUser>(() => LoginUser(getIt()));
  _registerFactoryIfAbsent<LogoutUser>(() => LogoutUser(getIt()));
  _registerFactoryIfAbsent<RefreshTokens>(() => RefreshTokens(getIt()));
  _registerFactoryIfAbsent<SendEmailOtp>(() => SendEmailOtp(getIt()));
  _registerFactoryIfAbsent<Verify2fa>(() => Verify2fa(getIt()));
  _registerFactoryIfAbsent<VerifyEmail>(() => VerifyEmail(getIt()));
  _registerFactoryIfAbsent<VerifyOtp>(() => VerifyOtp(getIt()));
  _registerFactoryIfAbsent<ForgotPassword>(() => ForgotPassword(getIt()));
  _registerFactoryIfAbsent<ResetPassword>(() => ResetPassword(getIt()));
  _registerFactoryIfAbsent<ChangePassword>(() => ChangePassword(getIt()));
  _registerFactoryIfAbsent<Enable2fa>(() => Enable2fa(getIt()));
  _registerFactoryIfAbsent<Confirm2fa>(() => Confirm2fa(getIt()));
  _registerFactoryIfAbsent<Disable2fa>(() => Disable2fa(getIt()));
  _registerFactoryIfAbsent<UpdateCachedUser2FAStatus>(
    () => UpdateCachedUser2FAStatus(getIt()),
  );
  _registerFactoryIfAbsent<UpdateCachedUserSubscriptionStatus>(
    () => UpdateCachedUserSubscriptionStatus(getIt()),
  );
  _registerFactoryIfAbsent<UpdateFcmToken>(() => UpdateFcmToken(getIt()));
}
