import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../features/auth/auth.dart';
import '../../features/device/device.dart';
import '../../features/home/domain/entities/device.dart';
import '../../features/home/presentation/cubit/home_cubit.dart';
import '../../features/hub/presentation/cubit/hub_cubit.dart';
import '../../features/hub/presentation/pages/hub_page.dart';
import '../../features/notifications/presentation/pages/notifications_page.dart';
import '../../features/settings/settings.dart';
import '../../features/splash/splash.dart';
import '../../features/subscription/presentation/cubit/subscription_cubit.dart';
import '../../shared/presentation/cubit/session/session_cubit.dart';
import '../../shared/presentation/widgets/quit_on_double_back.dart';
import '../constants/app_preferences.dart';
import '../dependencies/injection_container.dart';
import '../constants/app_routes.dart';
import '../utilities/transition_factory.dart';

part 'routes/auth_routes.dart';
part 'routes/settings_routes.dart';
part 'routes/notification_routes.dart';
part 'routes/device_routes.dart';

class AppRouter {
  /// Private constructor to prevent instantiation
  AppRouter._();

  static final rootNavKey = GlobalKey<NavigatorState>();

  static final goRouter = GoRouter(
    navigatorKey: rootNavKey,
    initialLocation: '/${AppRoutes.splashScreen}',
    routes: <RouteBase>[
      ShellRoute(
        builder: (context, state, child) => BlocProvider.value(
          value: getIt<SessionCubit>()..init(),
          child: child,
        ),
        routes: [
          _authRoutes(),
          ShellRoute(
            builder: (context, state, child) => QuitOnDoubleBack(
              child: MultiBlocProvider(
                providers: [
                  BlocProvider(
                    create: (context) => getIt<HubCubit>()..fetchWeather(),
                  ),
                  BlocProvider(
                    create: (context) =>
                        HomeCubit(getDevices: getIt())..initialize(),
                  ),
                  BlocProvider(
                    create: (context) => getIt<SubscriptionCubit>()
                      ..initialize(
                        context.read<SessionCubit>().state.maybeWhen(
                          authenticated: (_, hasActiveSubscription) =>
                              hasActiveSubscription,
                          orElse: () => false,
                        ),
                      ),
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
                  child: const HubPage(),
                ),
                routes: [
                  _settingsRoutes(),
                  _notificationRoutes(),
                  _deviceRoutes(),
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
    // onException: (context, state, router) => '/',
  );
}
