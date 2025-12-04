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
import 'core/dependencies/injection_container.dart' as dependency_injection;
import 'firebase_options.dart';

void main() async {
  SentryWidgetsFlutterBinding.ensureInitialized();
  MediaKit.ensureInitialized();
  initLogger();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await EasyLocalization.ensureInitialized();
  EasyLocalization.logger.enableLevels = [];
  await SentryFlutter.init(
    (options) {
      options.dsn = kReleaseMode
          ? "https://eee49d4aa8b16721af28a882d9fdf377@o4510266417610752.ingest.de.sentry.io/4510266422132816"
          : "";
      options.addIntegration(LoggingIntegration());
      options.environment = kReleaseMode ? 'production' : 'development';
      options.debug = kDebugMode;
      options.enableLogs = true;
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
              AppLocals.englishLocal,
              AppLocals.arabicLocal,
            ],
            path: 'assets/translations',
            startLocale: AppLocals.englishLocal,
            fallbackLocale: AppLocals.arabicLocal,
            child: const App(),
          ),
        ),
      );
    },
  );
}
