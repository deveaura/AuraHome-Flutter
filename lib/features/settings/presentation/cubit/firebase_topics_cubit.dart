import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/database/app_database.dart';
import '../../../../core/services/notifications_service.dart';

part 'firebase_topics_state.dart';
part 'firebase_topics_cubit.freezed.dart';

class FirebaseTopicsCubit extends Cubit<FirebaseTopicsState> {
  final AppDatabase _database;
  final NotificationsService _notificationsService;

  FirebaseTopicsCubit({
    required AppDatabase database,
    required NotificationsService notificationsService,
  })  : _database = database,
        _notificationsService = notificationsService,
        super(const FirebaseTopicsState.initial());

  void init() {
    _loadTopics();
  }

  void _loadTopics() {
    emit(const FirebaseTopicsState.loading());
    _database.firebaseTopicsDao.watchAll().listen(
      (topics) {
        if (!isClosed) {
          emit(FirebaseTopicsState.loaded(topics));
        }
      },
      onError: (error) {
        if (!isClosed) {
          emit(FirebaseTopicsState.error(error.toString()));
        }
      },
    );
  }

  Future<void> subscribeTopic(String topicName) async {
    if (topicName.trim().isEmpty) return;

    final trimmedTopic = topicName.trim();
    
    try {
      // Check if topic already exists
      final existing = await _database.firebaseTopicsDao.getByTopicName(trimmedTopic);
      if (existing != null) {
        emit(const FirebaseTopicsState.topicAlreadyExists());
        _loadTopics();
        return;
      }

      emit(const FirebaseTopicsState.subscribing());

      // Subscribe via Firebase
      await _notificationsService.subscribeToTopic(trimmedTopic);

      // Add to database
      await _database.firebaseTopicsDao.insertOrUpdateTopic(
        FirebaseTopicsCompanion.insert(
          topicName: trimmedTopic,
        ),
      );

      if (!isClosed) {
        emit(const FirebaseTopicsState.subscribeSuccess());
        _loadTopics();
      }
    } catch (e) {
      if (!isClosed) {
        emit(FirebaseTopicsState.error(e.toString()));
      }
    }
  }

  Future<void> unsubscribeTopic(String topicName) async {
    try {
      emit(const FirebaseTopicsState.unsubscribing());

      // Unsubscribe via Firebase
      await _notificationsService.unsubscribeFromTopic(topicName);

      // Remove from database
      await _database.firebaseTopicsDao.deleteByTopicName(topicName);

      if (!isClosed) {
        emit(const FirebaseTopicsState.unsubscribeSuccess());
        _loadTopics();
      }
    } catch (e) {
      if (!isClosed) {
        emit(FirebaseTopicsState.error(e.toString()));
      }
    }
  }

  Future<void> deleteAllTopics() async {
    try {
      emit(const FirebaseTopicsState.deletingAll());

      // Get all topics
      final topics = await _database.firebaseTopicsDao.all();

      // Unsubscribe from all topics
      for (final topic in topics) {
        await _notificationsService.unsubscribeFromTopic(topic.topicName);
      }

      // Clear database
      await _database.firebaseTopicsDao.clear();

      if (!isClosed) {
        emit(const FirebaseTopicsState.deleteAllSuccess());
        _loadTopics();
      }
    } catch (e) {
      if (!isClosed) {
        emit(FirebaseTopicsState.error(e.toString()));
      }
    }
  }
}
