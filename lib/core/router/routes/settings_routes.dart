part of '../app_router.dart';

RouteBase _settingsRoutes() => ShellRoute(
  builder: (context, state, child) => child,
  routes: [
    GoRoute(
      path: AppRoutes.settings,
      name: AppRoutes.settings,
      pageBuilder: TransitionFactory.slidingPageBuilder(child: SettingsPage()),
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
        GoRoute(
          path: AppRoutes.faq,
          name: AppRoutes.faq,
          pageBuilder: (context, state) =>
              TransitionFactory.slideTransitionPage(
                state: state,
                child: const FaqPage(),
              ),
        ),
        GoRoute(
          path: AppRoutes.termsOfService,
          name: AppRoutes.termsOfService,
          pageBuilder: (context, state) =>
              TransitionFactory.slideTransitionPage(
                state: state,
                child: const TermsOfServicePage(),
              ),
        ),
      ],
    ),
  ],
);
