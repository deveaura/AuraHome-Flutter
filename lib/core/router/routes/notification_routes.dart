part of '../app_router.dart';

RouteBase _notificationRoutes() => ShellRoute(
  builder: (context, state, child) => child,
  routes: [
    GoRoute(
      path: AppRoutes.notifications,
      name: AppRoutes.notifications,
      pageBuilder: TransitionFactory.slidingPageBuilder(
        child: NotificationsPage(),
      ),
    ),
  ],
);
