import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:media_kit/media_kit.dart';
import 'package:sentry_flutter/sentry_flutter.dart';
import 'package:sentry_logging/sentry_logging.dart';

import 'app.dart';
import 'core/constants/app_locals.dart';
import 'core/utilities/logger.dart';
import 'core/config/flavor/flavor_config.dart';
import 'core/dependencies/injection_container.dart' as dependency_injection;

Future<void> runMainApp({required FirebaseOptions firebaseOptions}) async {
  SentryWidgetsFlutterBinding.ensureInitialized();
  MediaKit.ensureInitialized();
  initLogger();
  await Firebase.initializeApp(options: firebaseOptions);
  await EasyLocalization.ensureInitialized();
  EasyLocalization.logger.enableLevels = [];
  await SentryFlutter.init(
    (options) {
      options.dsn = kReleaseMode ? FlavorConfig.instance.sentryDsn : "";
      options.addIntegration(LoggingIntegration());
      options.environment = FlavorConfig.instance.flavorName;
      options.debug = kDebugMode;
      // Example environment-aware sampling:
      final bool isProd = kReleaseMode;
      // Transactions: lower in prod to control volume
      final double tracesRate = isProd ? 0.05 : 1.0;
      // Profiling: fraction relative to tracesRate. Effective profile rate = tracesRate * profilesFraction
      final double profilesFraction = isProd ? 0.2 : 1.0;
      // Session replay: keep very low in prod, but capture more replays when errors happen
      final double replayOnError = isProd ? 0.8 : 1.0;

      options.tracesSampleRate = tracesRate;
      options.profilesSampleRate = profilesFraction;
      options.replay.onErrorSampleRate = replayOnError;
    },
    appRunner: () async {
      await dependency_injection.init();
      await SystemChrome.setPreferredOrientations([
        DeviceOrientation.portraitUp,
      ]);
      runApp(
        SentryWidget(
          child: EasyLocalization(
            supportedLocales: const [
              AppLocals.arabicLocal,
              AppLocals.englishLocal,
            ],
            path: 'assets/translations',
            startLocale: AppLocals.arabicLocal,
            fallbackLocale: AppLocals.englishLocal,
            child: const App(),
          ),
        ),
      );
    },
  );
}
