import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../features/auth/auth.dart';
import '../../features/home/home.dart';
import '../../features/settings/settings.dart';
import '../../features/splash/splash.dart';
import '../../shared/presentation/cubit/session/session_cubit.dart';
import '../../shared/presentation/widgets/quit_on_double_back.dart';
import '../constants/app_preferences.dart';
import '../database/app_database.dart';
import '../dependencies/injection_container.dart';
import '../constants/app_routes.dart';
import '../services/notifications_service.dart';
import '../utilities/transition_factory.dart';

class AppRouter {
  /// Private constructor to prevent instantiation
  AppRouter._();

  static final rootNavKey = GlobalKey<NavigatorState>();

  static final goRouter = GoRouter(
    navigatorKey: rootNavKey,
    initialLocation: '/${AppRoutes.splashScreen}',
    routes: <RouteBase>[
      GoRoute(
        path: '/${AppRoutes.splashScreen}',
        name: AppRoutes.splashScreen,
        builder: (context, state) => BlocProvider(
          create: (context) => SplashCubit(),
          child: const SplashPage(),
        ),
      ),
      GoRoute(
        path: '/${AppRoutes.login}',
        name: AppRoutes.login,
        pageBuilder: TransitionFactory.fadingPageBuilder(child: LoginPage()),
        routes: [
          GoRoute(
            path: AppRoutes.otpVerification,
            name: AppRoutes.otpVerification,
            pageBuilder: (context, state) {
              final extra = state.extra as Map<String, dynamic>;
              return TransitionFactory.slideTransitionPage(
                state: state,
                child: OtpVerificationPage(
                  userId: extra['user_id'] as int,
                  email: extra['email'] as String,
                  verificationType: extra['type'] as OtpVerificationType,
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
        ],
      ),
      ShellRoute(
        builder: (context, state, child) => QuitOnDoubleBack(
          child: MultiBlocProvider(
            providers: [
              BlocProvider(
                create: (context) => SessionCubit(
                  getTokens: getIt(),
                  getUser: getIt(),
                  logoutUser: getIt(),
                )..init(),
              ),
            ],
            child: child,
          ),
        ),
        routes: [
          GoRoute(
            path: '/',
            name: AppRoutes.home,
            pageBuilder: TransitionFactory.slidingPageBuilder(
              child: HomePage(),
            ),
            routes: [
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
                      child: BlocProvider(
                        create: (context) => FirebaseTopicsCubit(
                          database: getIt<AppDatabase>(),
                          notificationsService: getIt<NotificationsService>(),
                        ),
                        child: const FirebaseTopicsPage(),
                      ),
                    ),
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
      final homePath = state.namedLocation(AppRoutes.home);

      final isInLogin = loc.startsWith(loginPath);

      if (loc == splashPath) {
        return null; // always allow splash
      }

      if (shouldRedirectToHome) {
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
