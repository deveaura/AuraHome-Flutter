import 'package:drift/drift.dart';

@DataClassName('NotificationRow')
class NotificationsTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get title => text()();
  TextColumn get body => text()();

  /// Type of notification: 'device', 'subscription', or 'system'
  TextColumn get type => text()();

  /// JSON payload containing type-specific data (nullable for system notifications)
  TextColumn get data => text().nullable()();
  DateTimeColumn get timestamp => dateTime()();
  BoolColumn get read => boolean().withDefault(const Constant(false))();

  @override
  String get tableName => 'notifications';
}
