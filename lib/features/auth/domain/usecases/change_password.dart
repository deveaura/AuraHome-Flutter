import 'package:fpdart/fpdart.dart';

import '../../../../core/error/failure.dart';
import '../repositories/auth_repository.dart';

class ChangePassword {
  final AuthRepository _repository;

  const ChangePassword(this._repository);

  TaskEither<Failure, void> call(
    String oldPassword,
    String newPassword,
    String newPasswordConfirmation,
  ) {
    return _repository.changePassword(
      oldPassword,
      newPassword,
      newPasswordConfirmation,
    );
  }
}
