import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/firebase_topics_table.dart';

part 'firebase_topics_dao.g.dart';

/// Data Access Object for Firebase topics
@DriftAccessor(tables: [FirebaseTopics])
class FirebaseTopicsDao extends DatabaseAccessor<AppDatabase>
    with _$FirebaseTopicsDaoMixin {
  FirebaseTopicsDao(super.db);

  /// Insert or update a Firebase topic subscription
  Future<int> insertOrUpdateTopic(FirebaseTopicsCompanion data) =>
      into(firebaseTopics).insert(data, mode: InsertMode.insertOrReplace);

  /// Get a topic by name
  Future<FirebaseTopicRow?> getByTopicName(String topicName) {
    return (select(
      firebaseTopics,
    )..where((t) => t.topicName.equals(topicName))).getSingleOrNull();
  }

  /// List all subscribed topics
  Future<List<FirebaseTopicRow>> getAllSubscribed() {
    return (select(
      firebaseTopics,
    )..where((t) => t.isSubscribed.equals(true))).get();
  }

  /// List all topics
  Future<List<FirebaseTopicRow>> all() => select(firebaseTopics).get();

  /// Watch all topics (reactive stream)
  Stream<List<FirebaseTopicRow>> watchAll() => select(firebaseTopics).watch();

  /// Watch subscribed topics (reactive stream)
  Stream<List<FirebaseTopicRow>> watchSubscribed() {
    return (select(
      firebaseTopics,
    )..where((t) => t.isSubscribed.equals(true))).watch();
  }

  /// Update subscription status for a topic
  Future<int> updateSubscriptionStatus(String topicName, bool isSubscribed) {
    return (update(
      firebaseTopics,
    )..where((t) => t.topicName.equals(topicName))).write(
      FirebaseTopicsCompanion(
        isSubscribed: Value(isSubscribed),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  /// Delete a topic by name
  Future<int> deleteByTopicName(String topicName) => (delete(
    firebaseTopics,
  )..where((t) => t.topicName.equals(topicName))).go();

  /// Clear all topics
  Future<int> clear() => delete(firebaseTopics).go();
}
