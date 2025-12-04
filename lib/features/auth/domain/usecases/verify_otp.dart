import 'package:fpdart/fpdart.dart';

import '../../../../core/error/failure.dart';
import '../entities/otp_result/otp_result.dart';
import '../repositories/auth_repository.dart';

/// Usecase for verifying a generic OTP (not 2FA).
class VerifyOtp {
  final AuthRepository _repository;

  const VerifyOtp(this._repository);

  TaskEither<Failure, OtpResult> call(int userId, String otp) {
    return _repository.verifyOtp(userId, otp);
  }
}
