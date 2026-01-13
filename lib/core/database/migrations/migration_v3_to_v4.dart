import 'package:drift/drift.dart';

import '../app_database.dart';

/// Migration from version 3 to 4: Refactor notifications table to support multiple notification types
/// Replace device-specific columns (deviceToken, deviceType, alertType, value, threshold)
/// with flexible type and data columns
class MigrationV3ToV4 {
  static Future<void> migrate(Migrator migrator, AppDatabase db) async {
    // SQLite doesn't support ALTER COLUMN directly, so we need to:
    // 1. Create a new table with the new schema
    // 2. Transform and copy data from old table
    // 3. Drop old table
    // 4. Rename new table

    await db.customStatement('''
      CREATE TABLE notifications_new (
        id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
        title TEXT NOT NULL,
        body TEXT NOT NULL,
        type TEXT NOT NULL,
        data TEXT,
        timestamp INTEGER NOT NULL,
        read INTEGER NOT NULL DEFAULT 0
      )
    ''');

    // Transform existing device notifications to new format
    // Build JSON from device-specific columns and set type='device'
    await db.customStatement('''
      INSERT INTO notifications_new (
        id, title, body, type, data, timestamp, read
      )
      SELECT 
        id,
        title,
        body,
        'device' as type,
        json_object(
          'device_token', device_token,
          'device_type', device_type,
          'alert_type', alert_type,
          'value', value,
          'threshold', threshold
        ) as data,
        timestamp,
        read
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
