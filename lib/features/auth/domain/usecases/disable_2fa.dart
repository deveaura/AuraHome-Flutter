import 'package:fpdart/fpdart.dart';

import '../../../../core/error/failure.dart';
import '../repositories/auth_repository.dart';

/// Use case for disabling two-factor authentication
class Disable2fa {
  final AuthRepository _repository;

  const Disable2fa(this._repository);

  /// Disable 2FA for the current user
  /// Requires the user's current password for security
  TaskEither<Failure, void> call({required String password}) {
    return _repository.disable2fa(password);
  }
}
