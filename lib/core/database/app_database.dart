export 'daos/firebase_topics_dao.dart';

import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:sentry_drift/sentry_drift.dart';

import 'tables/firebase_topics_table.dart';
import 'daos/firebase_topics_dao.dart';

part 'app_database.g.dart';

@DriftDatabase(tables: [FirebaseTopics], daos: [FirebaseTopicsDao])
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
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration {
    return MigrationStrategy(
      onUpgrade: (migrator, from, to) async {
        // Future migrations will be added here:
        // Example:
        // if (from == 1) {
        //   await MigrationV1ToV2.migrate(migrator, this);
        // }
        // if (from <= 2) {
        //   await MigrationV2ToV3.migrate(migrator, this);
        // }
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
}
