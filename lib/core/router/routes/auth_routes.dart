part of '../app_router.dart';

RouteBase _authRoutes() => ShellRoute(
  builder: (context, state, child) => child,
  routes: [
    GoRoute(
      path: '/${AppRoutes.splashScreen}',
      name: AppRoutes.splashScreen,
      builder: (context, state) => const SplashPage(),
    ),
    GoRoute(
      path: '/${AppRoutes.login}',
      name: AppRoutes.login,
      pageBuilder: TransitionFactory.fadingPageBuilder(child: LoginPage()),
      routes: [
        GoRoute(
          path: AppRoutes.forgotPassword,
          name: AppRoutes.forgotPassword,
          pageBuilder: TransitionFactory.slidingPageBuilder(
            child: ForgotPasswordPage(),
          ),
          routes: [
            GoRoute(
              path: AppRoutes.passwordResetOtp,
              name: AppRoutes.passwordResetOtp,
              pageBuilder: (context, state) {
                final extra = state.extra as Map<String, dynamic>?;
                if (extra == null ||
                    !extra.containsKey('user_id') ||
                    !extra.containsKey('email') ||
                    !extra.containsKey('cubit')) {
                  return TransitionFactory.slideTransitionPage(
                    state: state,
                    child: const SizedBox.shrink(),
                  );
                }
                return TransitionFactory.slideTransitionPage(
                  state: state,
                  child: PasswordResetOtpPage(
                    userId: extra['user_id'] as int,
                    email: extra['email'] as String,
                    cubit: extra['cubit'] as ForgotPasswordCubit,
                  ),
                );
              },
              redirect: (context, state) {
                final extra = state.extra as Map<String, dynamic>?;
                final hasRequiredData =
                    extra != null &&
                    extra.containsKey('cubit') &&
                    extra.containsKey('user_id') &&
                    extra.containsKey('email');

                if (!hasRequiredData) {
                  return '/${AppRoutes.login}/${AppRoutes.forgotPassword}';
                }
                return null;
              },
            ),
            GoRoute(
              path: AppRoutes.resetPassword,
              name: AppRoutes.resetPassword,
              pageBuilder: (context, state) {
                final extra = state.extra as Map<String, dynamic>?;
                if (extra == null || !extra.containsKey('cubit')) {
                  return TransitionFactory.slideTransitionPage(
                    state: state,
                    child: const SizedBox.shrink(),
                  );
                }
                return TransitionFactory.slideTransitionPage(
                  state: state,
                  child: ResetPasswordPage(
                    cubit: extra['cubit'] as ForgotPasswordCubit,
                  ),
                );
              },
              redirect: (context, state) {
                final extra = state.extra as Map<String, dynamic>?;
                final hasRequiredData =
                    extra != null && extra.containsKey('cubit');

                if (!hasRequiredData) {
                  return '/${AppRoutes.login}/${AppRoutes.forgotPassword}';
                }
                return null;
              },
            ),
          ],
        ),
        GoRoute(
          path: AppRoutes.otpVerification,
          name: AppRoutes.otpVerification,
          pageBuilder: (context, state) {
            final extra = state.extra as Map<String, dynamic>?;
            // Defensive check - redirect should handle this, but hot reload can bypass
            if (extra == null ||
                !extra.containsKey('user_id') ||
                !extra.containsKey('email') ||
                !extra.containsKey('type')) {
              // Return empty page, redirect will handle navigation
              return TransitionFactory.slideTransitionPage(
                state: state,
                child: const SizedBox.shrink(),
              );
            }
            return TransitionFactory.slideTransitionPage(
              state: state,
              child: OtpVerificationPage(
                userId: extra['user_id'] as int,
                email: extra['email'] as String,
                verificationType: extra['type'] as OtpVerificationType,
                password: extra['password'] as String?,
              ),
            );
          },
          redirect: (context, state) {
            // Prevent direct access to OTP page without going through login
            final extra = state.extra as Map<String, dynamic>?;
            final fromLogin =
                extra != null &&
                extra.containsKey('type') &&
                extra.containsKey('user_id') &&
                extra.containsKey('email');

            if (!fromLogin) {
              return '/${AppRoutes.login}';
            }
            return null;
          },
        ),
        GoRoute(
          path: AppRoutes.backupCode,
          name: AppRoutes.backupCode,
          pageBuilder: (context, state) {
            final extra = state.extra as Map<String, dynamic>?;
            if (extra == null ||
                !extra.containsKey('user_id') ||
                !extra.containsKey('email')) {
              return TransitionFactory.slideTransitionPage(
                state: state,
                child: const SizedBox.shrink(),
              );
            }
            return TransitionFactory.slideTransitionPage(
              state: state,
              child: BackupCodePage(
                userId: extra['user_id'] as int,
                email: extra['email'] as String,
                password: extra['password'] as String?,
              ),
            );
          },
          redirect: (context, state) {
            final extra = state.extra as Map<String, dynamic>?;
            final hasRequiredData =
                extra != null &&
                extra.containsKey('user_id') &&
                extra.containsKey('email');

            if (!hasRequiredData) {
              return '/${AppRoutes.login}';
            }
            return null;
          },
        ),
        GoRoute(
          path: AppRoutes.changePassword,
          name: AppRoutes.changePassword,
          pageBuilder: (context, state) {
            final extra = state.extra as Map<String, dynamic>?;
            if (extra == null || !extra.containsKey('old_password')) {
              return TransitionFactory.slideTransitionPage(
                state: state,
                child: const SizedBox.shrink(),
              );
            }
            return TransitionFactory.slideTransitionPage(
              state: state,
              child: ChangePasswordPage(
                oldPassword: extra['old_password'] as String,
              ),
            );
          },
          redirect: (context, state) {
            final extra = state.extra as Map<String, dynamic>?;
            final hasRequiredData =
                extra != null && extra.containsKey('old_password');

            if (!hasRequiredData) {
              return '/${AppRoutes.login}';
            }
            return null;
          },
        ),
      ],
    ),
  ],
);
