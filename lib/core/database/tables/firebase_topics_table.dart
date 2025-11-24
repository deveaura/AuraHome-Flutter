import 'package:drift/drift.dart';

@DataClassName('FirebaseTopicRow')
class FirebaseTopics extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get topicName => text().unique()();
  BoolColumn get isSubscribed => boolean().withDefault(const Constant(true))();
  DateTimeColumn get subscribedAt =>
      dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().nullable()();

  @override
  String get tableName => 'firebase_topics';
}
