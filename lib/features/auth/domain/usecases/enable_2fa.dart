import 'package:fpdart/fpdart.dart';

import '../../../../core/error/failure.dart';
import '../entities/enable_2fa_result/enable_2fa_result.dart';
import '../repositories/auth_repository.dart';

/// Use case for enabling two-factor authentication
class Enable2fa {
  final AuthRepository _repository;

  const Enable2fa(this._repository);

  /// Enable 2FA with the specified method ('email' or 'app')
  /// Requires the user's current password for security
  TaskEither<Failure, Enable2faResult> call({
    required String method,
    required String password,
  }) {
    return _repository.enable2fa(method, password);
  }
}
