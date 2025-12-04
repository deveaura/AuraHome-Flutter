import 'package:fpdart/fpdart.dart';

import '../../../../core/error/failure.dart';
import '../repositories/auth_repository.dart';

class ResetPassword {
  final AuthRepository _repository;

  const ResetPassword(this._repository);

  TaskEither<Failure, void> call({
    required String token,
    required String newPassword,
    required String newPasswordConfirmation,
  }) {
    return _repository.resetPassword(
      token,
      newPassword,
      newPasswordConfirmation,
    );
  }
}
