part of 'firebase_topics_cubit.dart';

@freezed
class FirebaseTopicsState with _$FirebaseTopicsState {
  const factory FirebaseTopicsState.initial() = _Initial;
  const factory FirebaseTopicsState.loading() = _Loading;
  const factory FirebaseTopicsState.loaded(List<FirebaseTopicRow> topics) =
      _Loaded;
  const factory FirebaseTopicsState.subscribing() = _Subscribing;
  const factory FirebaseTopicsState.subscribeSuccess() = _SubscribeSuccess;
  const factory FirebaseTopicsState.unsubscribing() = _Unsubscribing;
  const factory FirebaseTopicsState.unsubscribeSuccess() = _UnsubscribeSuccess;
  const factory FirebaseTopicsState.deletingAll() = _DeletingAll;
  const factory FirebaseTopicsState.deleteAllSuccess() = _DeleteAllSuccess;
  const factory FirebaseTopicsState.topicAlreadyExists() = _TopicAlreadyExists;
  const factory FirebaseTopicsState.error(String message) = _Error;
}
