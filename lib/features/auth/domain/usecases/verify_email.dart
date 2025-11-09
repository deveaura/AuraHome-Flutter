import 'package:fpdart/fpdart.dart';

import '../../../../core/error/failure.dart';
import '../entities/verify_email_result/verify_email_result.dart';
import '../repositories/auth_repository.dart';

class VerifyEmail {
  final AuthRepository _repository;

  const VerifyEmail(this._repository);

  TaskEither<Failure, VerifyEmailResult> call(int userId, String otp) {
    return _repository.verifyEmail(userId, otp);
  }
}
