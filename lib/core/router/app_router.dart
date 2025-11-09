import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/auth.dart';
import '../../features/auth/presentation/pages/otp/otp_verification_page.dart';
import '../../features/home/home.dart';
import '../../features/splash/splash.dart';
import '../../shared/presentation/cubit/session/session_cubit.dart';
import '../../shared/presentation/widgets/quit_on_double_back.dart';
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
                create: (context) =>
                    SessionCubit(getTokens: getIt(), getUser: getIt())..init(),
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
            routes: [],
          ),
        ],
      ),
    ],
    redirect: (context, state) {
      // final shouldRedirectToHome =
      //     getIt<SharedPreferencesWithCache>().getBool(
      //       AppPreferences.shouldRedirectToHome,
      //     ) ??
      //     false;
      // final loc = state.uri.path;

      // final splashPath = '/${AppRoutes.splashScreen}';
      // final onboardingPath = '/${AppRoutes.onboarding}';
      // final welcomeRoot = '/${AppRoutes.welcome}';
      // final homePath = state.namedLocation(AppRoutes.home);

      // final isOnboarding = loc == onboardingPath;
      // final isInWelcome = loc.startsWith(welcomeRoot);

      // if (loc == splashPath) {
      //   return null; // always allow splash
      // }

      // if (shouldRedirectToHome) {
      //   if (isOnboarding || isInWelcome) {
      //     return homePath; // redirect away from blocked pages
      //   }
      //   return null; // allow everything else
      // }

      // // Not logged in or guest: keep them on onboarding/welcome, otherwise send to onboarding
      // if (!isOnboarding && !isInWelcome) {
      //   return onboardingPath;
      // }

      return null;
    },
  );
}
