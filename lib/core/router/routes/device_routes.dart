part of '../app_router.dart';

RouteBase _deviceRoutes() => ShellRoute(
  builder: (context, state, child) => child,
  routes: [
    GoRoute(
      path: AppRoutes.deviceDetails,
      name: AppRoutes.deviceDetails,
      pageBuilder: (context, state) {
        return TransitionFactory.slideTransitionPage(
          state: state,
          child: DevicePage(device: state.extra as Device),
        );
      },
      redirect: (context, state) {
        final device = state.extra as Device?;
        if (device == null) {
          return '/${AppRoutes.home}';
        }
        return null;
      },
    ),
  ],
);
