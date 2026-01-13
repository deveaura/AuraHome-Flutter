export 'daos/firebase_topics_dao.dart';
export 'daos/notifications_dao.dart';

import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:sentry_drift/sentry_drift.dart';

import 'tables/firebase_topics_table.dart';
import 'daos/firebase_topics_dao.dart';
import 'tables/notifications_table.dart';
import 'daos/notifications_dao.dart';
import 'migrations/migration_v1_to_v2.dart';
import 'migrations/migration_v2_to_v3.dart';
import 'migrations/migration_v3_to_v4.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [FirebaseTopics, NotificationsTable],
  daos: [FirebaseTopicsDao, NotificationsDao],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase._(super.executor);

  static Future<AppDatabase> create() async {
    final dir = await getApplicationDocumentsDirectory();
    final file = File(p.join(dir.path, 'app.db'));

    // Create the database executor with Sentry query interceptor for performance monitoring
    final executor = NativeDatabase.createInBackground(
      file,
    ).interceptWith(SentryQueryInterceptor(databaseName: 'app.db'));

    return AppDatabase._(executor);
  }

  @override
  int get schemaVersion => 4;

  @override
  MigrationStrategy get migration {
    return MigrationStrategy(
      onUpgrade: (migrator, from, to) async {
        // Future migrations will be added here:
        if (from == 1) {
          await MigrationV1ToV2.migrate(migrator, this);
        }
        if (from <= 2) {
          await MigrationV2ToV3.migrate(migrator, this);
        }
        if (from <= 3) {
          await MigrationV3ToV4.migrate(migrator, this);
        }
      },
      beforeOpen: (details) async {
        // Validate migrations in debug mode
        if (details.wasCreated) {
          // New database, no migration needed
          return;
        }

        // In debug mode, validate that the schema matches expectations
        assert(() {
          // You can add schema validation here if needed
          return true;
        }());
      },
    );
  }

  /// Clears all data from the database
  /// Should be called on logout or when switching users
  Future<void> clearAllData() async {
    await firebaseTopicsDao.clear();
    await notificationsDao.clearAll();
  }
}
