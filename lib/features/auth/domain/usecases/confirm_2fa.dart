import 'package:fpdart/fpdart.dart';

import '../../../../core/error/failure.dart';
import '../repositories/auth_repository.dart';

/// Use case for confirming two-factor authentication setup
/// This is used after enabling 2FA with the 'app' method
/// to verify that the user has correctly set up their authenticator app
class Confirm2fa {
  final AuthRepository _repository;

  const Confirm2fa(this._repository);

  /// Confirm 2FA setup with a code from the authenticator app
  TaskEither<Failure, void> call({required String code}) {
    return _repository.confirm2fa(code);
  }
}
