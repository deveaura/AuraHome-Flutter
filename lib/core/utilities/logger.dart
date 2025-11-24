import 'package:sentry_flutter/sentry_flutter.dart';
import 'package:flutter/foundation.dart';
import 'package:logging/logging.dart';

/// Global logger instance for the application.
/// This logger is integrated with Sentry via sentry_logging package.
final logger = Logger('AuraHome');

/// Initialize the logging system.
/// Call this once at app startup, before other operations.
void initLogger() {
  // Set up hierarchical logging to enable all log levels
  hierarchicalLoggingEnabled = true;

  // Set different log levels based on build mode
  Logger.root.level = kReleaseMode ? Level.WARNING : Level.ALL;

  // Console output for log records (useful during development).
  Logger.root.onRecord.listen((record) {
    final buffer = StringBuffer()
      ..write('LOG ')
      ..write('[${record.level.name}] ')
      ..write('${record.loggerName}: ')
      ..write(record.message);
    if (record.error != null) {
      buffer.write(' Error: ${record.error}');
    }
    if (record.stackTrace != null) {
      buffer.write('\n${record.stackTrace}');
    }

    if (!kReleaseMode) {
      debugPrint(buffer.toString());
    }

    // --- Sentry integration: add breadcrumb for all records ---
    try {
      Sentry.addBreadcrumb(
        Breadcrumb(
          message: buffer.toString(),
          level: _sentryLevelFromLogLevel(record.level),
          category: record.loggerName,
        ),
      );
    } catch (_) {
      // ignore any Sentry errors from logging
    }

    // --- Send errors as Sentry events (adjust threshold as needed) ---
    if (record.level >= Level.SEVERE) {
      final dynamic throwable = record.error ?? record.message;
      try {
        // Fire-and-forget; you may await if you need the returned SentryId
        Sentry.captureException(throwable, stackTrace: record.stackTrace);
      } catch (_) {
        // ignore Sentry failures here
      }
    }
  });
}

SentryLevel _sentryLevelFromLogLevel(Level level) {
  if (level >= Level.SEVERE) return SentryLevel.error;
  if (level >= Level.WARNING) return SentryLevel.warning;
  if (level >= Level.INFO) return SentryLevel.info;
  return SentryLevel.debug;
}
