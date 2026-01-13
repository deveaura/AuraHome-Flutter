import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

/// Minimal test database wrapper
class TestDb extends GeneratedDatabase {
  TestDb(super.e);

  @override
  final int schemaVersion = 3;

  @override
  final List<TableInfo> allTables = const [];
}

void main() {
  late TestDb database;

  setUp(() async {
    // Create an in-memory database for testing
    database = TestDb(NativeDatabase.memory());
  });

  tearDown(() async {
    await database.close();
  });

  /// Helper to create old schema (version 3)
  Future<void> createOldSchema() async {
    await database.customStatement('''
      CREATE TABLE notifications (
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
  }

  /// Helper to execute migration V3 to V4
  Future<void> runMigration() async {
    // Create the new table structure
    await database.customStatement('''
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

    // Transform and copy data
    await database.customStatement('''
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
    await database.customStatement('DROP TABLE notifications');

    // Rename new table
    await database.customStatement(
      'ALTER TABLE notifications_new RENAME TO notifications',
    );
  }

  group('MigrationV3ToV4', () {
    test('should migrate basic device notification correctly', () async {
      await createOldSchema();

      // Insert test data with old schema
      await database.customInsert(
        '''
        INSERT INTO notifications 
        (title, body, device_token, device_type, alert_type, value, threshold, timestamp, read)
        VALUES 
        (?, ?, ?, ?, ?, ?, ?, ?, ?)
        ''',
        variables: [
          Variable.withString('Emergency Alert'),
          Variable.withString('Emergency word used'),
          Variable.withString('device-123'),
          Variable.withString('TEP'),
          Variable.withString('Emergency'),
          Variable.withString('unknown'),
          Variable(null),
          Variable.withInt(DateTime.now().millisecondsSinceEpoch),
          Variable.withInt(0),
        ],
      );

      // Run migration
      await runMigration();

      // Verify new schema
      final result = await database
          .customSelect(
            'SELECT id, title, body, type, data, timestamp, read FROM notifications',
          )
          .get();

      expect(result.length, 1);
      expect(result.first.data['title'], 'Emergency Alert');
      expect(result.first.data['body'], 'Emergency word used');
      expect(result.first.data['type'], 'device');
      expect(result.first.data['read'], 0);

      // Verify JSON data structure
      final jsonData = result.first.data['data'] as String;
      expect(jsonData, contains('"device_token":"device-123"'));
      expect(jsonData, contains('"device_type":"TEP"'));
      expect(jsonData, contains('"alert_type":"Emergency"'));
      expect(jsonData, contains('"value":"unknown"'));
      expect(jsonData, contains('"threshold":null'));
    });

    test('should migrate device notification with threshold', () async {
      await createOldSchema();

      // Insert test data with threshold
      await database.customInsert(
        '''
        INSERT INTO notifications 
        (title, body, device_token, device_type, alert_type, value, threshold, timestamp, read)
        VALUES 
        (?, ?, ?, ?, ?, ?, ?, ?, ?)
        ''',
        variables: [
          Variable.withString('Temperature Alert'),
          Variable.withString('High temperature'),
          Variable.withString('sensor-456'),
          Variable.withString('GTP'),
          Variable.withString('Temperature'),
          Variable.withString('35.5'),
          Variable.withString('30.0'),
          Variable.withInt(DateTime.now().millisecondsSinceEpoch),
          Variable.withInt(0),
        ],
      );

      // Run migration
      await runMigration();

      // Verify migration
      final result = await database
          .customSelect(
            'SELECT data FROM notifications WHERE title = ?',
            variables: [Variable.withString('Temperature Alert')],
          )
          .get();

      final jsonData = result.first.data['data'] as String;
      expect(jsonData, contains('"threshold":"30.0"'));
      expect(jsonData, contains('"value":"35.5"'));
    });

    test(
      'should migrate multiple notifications with various alert types',
      () async {
        await createOldSchema();

        final now = DateTime.now().millisecondsSinceEpoch;

        // Insert multiple test notifications
        await database.customInsert(
          '''
        INSERT INTO notifications 
        (title, body, device_token, device_type, alert_type, value, threshold, timestamp, read)
        VALUES 
        (?, ?, ?, ?, ?, ?, ?, ?, ?)
        ''',
          variables: [
            Variable.withString('Door Alert'),
            Variable.withString('Door opened'),
            Variable.withString('door-001'),
            Variable.withString('DLP'),
            Variable.withString('Door'),
            Variable.withString('unlocked'),
            Variable(null),
            Variable.withInt(now),
            Variable.withInt(0),
          ],
        );
        await database.customInsert(
          '''
        INSERT INTO notifications 
        (title, body, device_token, device_type, alert_type, value, threshold, timestamp, read)
        VALUES 
        (?, ?, ?, ?, ?, ?, ?, ?, ?)
        ''',
          variables: [
            Variable.withString('Gas Alert'),
            Variable.withString('Gas detected'),
            Variable.withString('sensor-002'),
            Variable.withString('GTP'),
            Variable.withString('Gas'),
            Variable.withString('150 ppm'),
            Variable.withString('100 ppm'),
            Variable.withInt(now),
            Variable.withInt(1),
          ],
        );
        await database.customInsert(
          '''
        INSERT INTO notifications 
        (title, body, device_token, device_type, alert_type, value, threshold, timestamp, read)
        VALUES 
        (?, ?, ?, ?, ?, ?, ?, ?, ?)
        ''',
          variables: [
            Variable.withString('Threat Alert'),
            Variable.withString('Armed person detected'),
            Variable.withString('camera-003'),
            Variable.withString('DGP'),
            Variable.withString('Threat'),
            Variable.withString('detected'),
            Variable(null),
            Variable.withInt(now),
            Variable.withInt(0),
          ],
        );

        // Run migration
        await runMigration();

        // Verify all notifications migrated
        final result = await database
            .customSelect(
              'SELECT id, title, type FROM notifications ORDER BY title',
            )
            .get();

        expect(result.length, 3);
        expect(result[0].data['title'], 'Door Alert');
        expect(result[0].data['type'], 'device');
        expect(result[1].data['title'], 'Gas Alert');
        expect(result[1].data['type'], 'device');
        expect(result[2].data['title'], 'Threat Alert');
        expect(result[2].data['type'], 'device');
      },
    );

    test('should preserve read status during migration', () async {
      await createOldSchema();

      final now = DateTime.now().millisecondsSinceEpoch;

      // Insert notifications with different read statuses
      await database.customInsert(
        '''
        INSERT INTO notifications 
        (title, body, device_token, device_type, alert_type, value, threshold, timestamp, read)
        VALUES 
        (?, ?, ?, ?, ?, ?, ?, ?, ?)
        ''',
        variables: [
          Variable.withString('Unread Notification'),
          Variable.withString('Body'),
          Variable.withString('device-1'),
          Variable.withString('TEP'),
          Variable.withString('Alert'),
          Variable.withString('value1'),
          Variable(null),
          Variable.withInt(now),
          Variable.withInt(0),
        ],
      );
      await database.customInsert(
        '''
        INSERT INTO notifications 
        (title, body, device_token, device_type, alert_type, value, threshold, timestamp, read)
        VALUES 
        (?, ?, ?, ?, ?, ?, ?, ?, ?)
        ''',
        variables: [
          Variable.withString('Read Notification'),
          Variable.withString('Body'),
          Variable.withString('device-2'),
          Variable.withString('TEP'),
          Variable.withString('Alert'),
          Variable.withString('value2'),
          Variable(null),
          Variable.withInt(now),
          Variable.withInt(1),
        ],
      );

      // Run migration
      await runMigration();

      // Verify read statuses preserved
      final result = await database
          .customSelect('SELECT title, read FROM notifications ORDER BY title')
          .get();

      expect(result[0].data['title'], 'Read Notification');
      expect(result[0].data['read'], 1);
      expect(result[1].data['title'], 'Unread Notification');
      expect(result[1].data['read'], 0);
    });

    test('should preserve timestamp during migration', () async {
      await createOldSchema();

      final testTimestamp = DateTime(
        2025,
        1,
        1,
        12,
        0,
        0,
      ).millisecondsSinceEpoch;

      // Insert notification with specific timestamp
      await database.customInsert(
        '''
        INSERT INTO notifications 
        (title, body, device_token, device_type, alert_type, value, threshold, timestamp, read)
        VALUES 
        (?, ?, ?, ?, ?, ?, ?, ?, ?)
        ''',
        variables: [
          Variable.withString('Test Notification'),
          Variable.withString('Body'),
          Variable.withString('device-1'),
          Variable.withString('TEP'),
          Variable.withString('Alert'),
          Variable.withString('value1'),
          Variable(null),
          Variable.withInt(testTimestamp),
          Variable.withInt(0),
        ],
      );

      // Run migration
      await runMigration();

      // Verify timestamp preserved
      final result = await database
          .customSelect('SELECT timestamp FROM notifications')
          .get();

      expect(result.first.data['timestamp'], testTimestamp);
    });

    test('should handle special characters in values', () async {
      await createOldSchema();

      // Insert notification with special characters
      await database.customInsert(
        '''
        INSERT INTO notifications 
        (title, body, device_token, device_type, alert_type, value, threshold, timestamp, read)
        VALUES 
        (?, ?, ?, ?, ?, ?, ?, ?, ?)
        ''',
        variables: [
          Variable.withString('حالة طوارئ 🚨'),
          Variable.withString('تم استخدام كلمة الطوارئ'),
          Variable.withString('05278ba6-ebd1-4e94-bc04-f573d7113670'),
          Variable.withString('TEP'),
          Variable.withString('Emergency'),
          Variable.withString('unknown'),
          Variable(null),
          Variable.withInt(DateTime.now().millisecondsSinceEpoch),
          Variable.withInt(0),
        ],
      );

      // Run migration
      await runMigration();

      // Verify special characters preserved
      final result = await database
          .customSelect('SELECT title, body, data FROM notifications')
          .get();

      expect(result.first.data['title'], 'حالة طوارئ 🚨');
      expect(result.first.data['body'], 'تم استخدام كلمة الطوارئ');

      final jsonData = result.first.data['data'] as String;
      expect(jsonData, contains('05278ba6-ebd1-4e94-bc04-f573d7113670'));
    });

    test('should handle empty threshold as null in JSON', () async {
      await createOldSchema();

      // Insert notification with NULL threshold
      await database.customInsert(
        '''
        INSERT INTO notifications 
        (title, body, device_token, device_type, alert_type, value, threshold, timestamp, read)
        VALUES 
        (?, ?, ?, ?, ?, ?, ?, ?, ?)
        ''',
        variables: [
          Variable.withString('Test'),
          Variable.withString('Body'),
          Variable.withString('device-1'),
          Variable.withString('TEP'),
          Variable.withString('Alert'),
          Variable.withString('value1'),
          Variable(null),
          Variable.withInt(DateTime.now().millisecondsSinceEpoch),
          Variable.withInt(0),
        ],
      );

      // Run migration
      await runMigration();

      // Verify threshold is null in JSON
      final result = await database
          .customSelect('SELECT data FROM notifications')
          .get();

      final jsonData = result.first.data['data'] as String;
      expect(jsonData, contains('"threshold":null'));
    });

    test('should migrate notifications with various device types', () async {
      await createOldSchema();

      final now = DateTime.now().millisecondsSinceEpoch;

      // Insert notifications with all device types (GTP, DLP, DGP, TEP)
      await database.customInsert(
        '''
        INSERT INTO notifications 
        (title, body, device_token, device_type, alert_type, value, threshold, timestamp, read)
        VALUES 
        (?, ?, ?, ?, ?, ?, ?, ?, ?)
        ''',
        variables: [
          Variable.withString('Gas Alert'),
          Variable.withString('Gas leak detected'),
          Variable.withString('gtp-device-1'),
          Variable.withString('GTP'),
          Variable.withString('Gas'),
          Variable.withString('200 ppm'),
          Variable.withString('100 ppm'),
          Variable.withInt(now),
          Variable.withInt(0),
        ],
      );
      await database.customInsert(
        '''
        INSERT INTO notifications 
        (title, body, device_token, device_type, alert_type, value, threshold, timestamp, read)
        VALUES 
        (?, ?, ?, ?, ?, ?, ?, ?, ?)
        ''',
        variables: [
          Variable.withString('Door Unlocked'),
          Variable.withString('Front door opened'),
          Variable.withString('dlp-device-2'),
          Variable.withString('DLP'),
          Variable.withString('Door'),
          Variable.withString('unlocked'),
          Variable(null),
          Variable.withInt(now),
          Variable.withInt(0),
        ],
      );
      await database.customInsert(
        '''
        INSERT INTO notifications 
        (title, body, device_token, device_type, alert_type, value, threshold, timestamp, read)
        VALUES 
        (?, ?, ?, ?, ?, ?, ?, ?, ?)
        ''',
        variables: [
          Variable.withString('Threat Detected'),
          Variable.withString('Weapon detected'),
          Variable.withString('dgp-device-3'),
          Variable.withString('DGP'),
          Variable.withString('Threat'),
          Variable.withString('armed'),
          Variable(null),
          Variable.withInt(now),
          Variable.withInt(0),
        ],
      );
      await database.customInsert(
        '''
        INSERT INTO notifications 
        (title, body, device_token, device_type, alert_type, value, threshold, timestamp, read)
        VALUES 
        (?, ?, ?, ?, ?, ?, ?, ?, ?)
        ''',
        variables: [
          Variable.withString('Emergency Alert'),
          Variable.withString('Emergency word detected'),
          Variable.withString('tep-device-4'),
          Variable.withString('TEP'),
          Variable.withString('Emergency'),
          Variable.withString('triggered'),
          Variable(null),
          Variable.withInt(now),
          Variable.withInt(0),
        ],
      );

      // Run migration
      await runMigration();

      // Verify all device types migrated correctly
      final results = await database
          .customSelect('SELECT title, data FROM notifications ORDER BY title')
          .get();

      expect(results.length, 4);
      expect(results[0].data['title'], 'Door Unlocked');
      expect(results[0].data['data'], contains('"device_type":"DLP"'));
      expect(results[1].data['title'], 'Emergency Alert');
      expect(results[1].data['data'], contains('"device_type":"TEP"'));
      expect(results[2].data['title'], 'Gas Alert');
      expect(results[2].data['data'], contains('"device_type":"GTP"'));
      expect(results[3].data['title'], 'Threat Detected');
      expect(results[3].data['data'], contains('"device_type":"DGP"'));
    });
  });
}
