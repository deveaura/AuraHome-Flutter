import 'package:fpdart/fpdart.dart';

import '../../../../core/error/failure.dart';
import '../repositories/auth_repository.dart';

class ForgotPassword {
  final AuthRepository _repository;

  const ForgotPassword(this._repository);

  TaskEither<Failure, int> call(String email) {
    return _repository.forgotPassword(email);
  }
}
