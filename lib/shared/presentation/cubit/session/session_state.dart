part of 'session_cubit.dart';

@freezed
class SessionState with _$SessionState {
  const factory SessionState.initial() = _Initial;
  const factory SessionState.unauthenticated() = _Unauthenticated;
  const factory SessionState.loading() = _Loading;
  const factory SessionState.authenticated({
    required User user,
    required bool hasActiveSubscription,
  }) = _Authenticated;
  const factory SessionState.failure(String message) = _Failure;
}
