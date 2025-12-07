import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../features/auth/auth.dart';
import '../../features/home/home.dart';
import '../../features/notifications/presentation/pages/notifications_page.dart';
import '../../features/settings/settings.dart';
import '../../features/splash/splash.dart';
import '../../shared/presentation/cubit/session/session_cubit.dart';
import '../../shared/presentation/widgets/quit_on_double_back.dart';
import '../constants/app_preferences.dart';
import '../dependencies/injection_container.dart';
import '../constants/app_routes.dart';
import '../utilities/transition_factory.dart';

class AppRouter {
  /// Private constructor to prevent instantiation
  AppRouter._();

  static final rootNavKey = GlobalKey<NavigatorState>();

  static final goRouter = GoRouter(
    navigatorKey: rootNavKey,
    initialLocation: '/${AppRoutes.splashScreen}',
    routes: [
      ShellRoute(
        builder: (context, state, child) =>
            BlocProvider.value(value: getIt<SessionCubit>(), child: child),
        routes: <RouteBase>[
          GoRoute(
            path: '/${AppRoutes.splashScreen}',
            name: AppRoutes.splashScreen,
            builder: (context, state) => const SplashPage(),
          ),
          GoRoute(
            path: '/${AppRoutes.login}',
            name: AppRoutes.login,
            pageBuilder: TransitionFactory.fadingPageBuilder(
              child: LoginPage(),
            ),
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
          ShellRoute(
            builder: (context, state, child) => QuitOnDoubleBack(child: child),
            routes: [
              GoRoute(
                path: '/',
                name: AppRoutes.home,
                pageBuilder: TransitionFactory.slidingPageBuilder(
                  child: HomePage(),
                ),
                routes: [
                  GoRoute(
                    path: AppRoutes.notifications,
                    name: AppRoutes.notifications,
                    pageBuilder: TransitionFactory.slidingPageBuilder(
                      child: NotificationsPage(),
                    ),
                  ),
                  GoRoute(
                    path: AppRoutes.settings,
                    name: AppRoutes.settings,
                    pageBuilder: TransitionFactory.slidingPageBuilder(
                      child: SettingsPage(),
                    ),
                    routes: [
                      GoRoute(
                        path: AppRoutes.firebaseTopics,
                        name: AppRoutes.firebaseTopics,
                        pageBuilder: (context, state) =>
                            TransitionFactory.slideTransitionPage(
                              state: state,
                              child: const FirebaseTopicsPage(),
                            ),
                      ),
                      GoRoute(
                        path: AppRoutes.twoFactorAuth,
                        name: AppRoutes.twoFactorAuth,
                        pageBuilder: (context, state) =>
                            TransitionFactory.slideTransitionPage(
                              state: state,
                              child: const TwoFactorAuthPage(),
                            ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    ],
    redirect: (context, state) {
      final shouldRedirectToHome =
          getIt<SharedPreferencesWithCache>().getBool(
            AppPreferences.shouldRedirectToHome,
          ) ??
          false;
      final loc = state.uri.path;

      final splashPath = '/${AppRoutes.splashScreen}';
      final loginPath = '/${AppRoutes.login}';
      final changePasswordPath =
          '/${AppRoutes.login}/${AppRoutes.changePassword}';
      final homePath = state.namedLocation(AppRoutes.home);

      final isInLogin = loc.startsWith(loginPath);
      final isChangePassword = loc == changePasswordPath;

      if (loc == splashPath) {
        return null; // always allow splash
      }

      if (shouldRedirectToHome) {
        // Allow change password page even when logged in
        if (isChangePassword) {
          return null;
        }
        if (isInLogin) {
          return homePath; // redirect away from blocked pages
        }
        return null; // allow everything else
      }

      // Not logged in or guest: keep them on onboarding/welcome, otherwise send to onboarding
      if (!isInLogin) {
        return loginPath;
      }

      return null;
    },
  );
}
