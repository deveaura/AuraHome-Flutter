import 'package:fpdart/fpdart.dart';

import '../../../../core/error/failure.dart';
import '../repositories/auth_repository.dart';

class SendEmailOtp {
  final AuthRepository _repository;

  SendEmailOtp(this._repository);

  TaskEither<Failure, int> call(String email) {
    return _repository.sendVerificationEmail(email);
  }
}
