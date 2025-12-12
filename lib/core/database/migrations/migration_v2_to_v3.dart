import 'package:drift/drift.dart';

import '../app_database.dart';

/// Migration from version 2 to 3: Make threshold column nullable in notifications table
class MigrationV2ToV3 {
  static Future<void> migrate(Migrator migrator, AppDatabase db) async {
    // SQLite doesn't support ALTER COLUMN directly, so we need to:
    // 1. Create a new table with the correct schema
    // 2. Copy data from old table
    // 3. Drop old table
    // 4. Rename new table

    await db.customStatement('''
      CREATE TABLE notifications_new (
        id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
        title TEXT NOT NULL,
        body TEXT NOT NULL,
        device_token TEXT NOT NULL,
        device_type TEXT NOT NULL,
        alert_type TEXT NOT NULL,
        value TEXT NOT NULL,
        threshold TEXT,
        timestamp INTEGER NOT NULL,
        read INTEGER NOT NULL DEFAULT 0
      )
    ''');

    // Copy existing data
    await db.customStatement('''
      INSERT INTO notifications_new (
        id, title, body, device_token, device_type, alert_type,
        value, threshold, timestamp, read
      )
      SELECT 
        id, title, body, device_token, device_type, alert_type,
        value, threshold, timestamp, read
      FROM notifications
    ''');

    // Drop old table
    await db.customStatement('DROP TABLE notifications');

    // Rename new table
    await db.customStatement(
      'ALTER TABLE notifications_new RENAME TO notifications',
    );
  }
}
