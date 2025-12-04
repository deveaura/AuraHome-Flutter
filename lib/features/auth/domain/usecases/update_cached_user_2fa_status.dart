import '../repositories/auth_repository.dart';

/// Use case for updating the cached user's 2FA status
class UpdateCachedUser2FAStatus {
  final AuthRepository _repository;

  const UpdateCachedUser2FAStatus(this._repository);

  /// Update the cached user's 2FA status after enabling or disabling 2FA
  Future<void> call({required bool twoFactorEnabled, String? twoFactorMethod}) {
    return _repository.updateCachedUser2FAStatus(
      twoFactorEnabled: twoFactorEnabled,
      twoFactorMethod: twoFactorMethod,
    );
  }
}
