// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'firebase_topics_dao.dart';

// ignore_for_file: type=lint
mixin _$FirebaseTopicsDaoMixin on DatabaseAccessor<AppDatabase> {
  $FirebaseTopicsTable get firebaseTopics => attachedDatabase.firebaseTopics;
  FirebaseTopicsDaoManager get managers => FirebaseTopicsDaoManager(this);
}

class FirebaseTopicsDaoManager {
  final _$FirebaseTopicsDaoMixin _db;
  FirebaseTopicsDaoManager(this._db);
  $$FirebaseTopicsTableTableManager get firebaseTopics =>
      $$FirebaseTopicsTableTableManager(
        _db.attachedDatabase,
        _db.firebaseTopics,
      );
}
