import 'package:drift/drift.dart';

@DataClassName('NotificationRow')
class NotificationsTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get title => text()();
  TextColumn get body => text()();
  TextColumn get deviceToken => text()();
  TextColumn get deviceType => text()();
  TextColumn get alertType => text()();
  TextColumn get value => text()();
  TextColumn get threshold => text().nullable()();
  DateTimeColumn get timestamp => dateTime()();
  BoolColumn get read => boolean().withDefault(const Constant(false))();

  @override
  String get tableName => 'notifications';
}
