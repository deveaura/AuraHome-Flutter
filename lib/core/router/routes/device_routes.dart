part of '../app_router.dart';

RouteBase _deviceRoutes() => ShellRoute(
  builder: (context, state, child) => child,
  routes: [
    GoRoute(
      path: AppRoutes.deviceDetails,
      name: AppRoutes.deviceDetails,
      pageBuilder: TransitionFactory.slidingPageBuilder(child: Placeholder()),
    ),
  ],
);
