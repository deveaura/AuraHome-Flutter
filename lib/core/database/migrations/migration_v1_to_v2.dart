import 'package:drift/drift.dart';

import '../app_database.dart';

/// Migration from version 1 to 2: Add notifications table
class MigrationV1ToV2 {
  static Future<void> migrate(Migrator migrator, AppDatabase db) async {
    // Create the notifications table
    await migrator.createTable(db.notificationsTable);
  }
}
