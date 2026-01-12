import '../repositories/auth_repository.dart';

/// Use case for updating the cached user's subscription status
class UpdateCachedUserSubscriptionStatus {
  final AuthRepository _repository;

  const UpdateCachedUserSubscriptionStatus(this._repository);

  /// Update the cached user's subscription status when it changes
  Future<void> call({required bool isSubscribed}) {
    return _repository.updateCachedUserSubscriptionStatus(
      isSubscribed: isSubscribed,
    );
  }
}
