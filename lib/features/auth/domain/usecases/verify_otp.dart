import 'package:fpdart/fpdart.dart';

import '../../../../core/error/failure.dart';
import '../entities/login_result/login_result.dart';
import '../repositories/auth_repository.dart';

class VerifyOtp {
  final AuthRepository _repository;

  const VerifyOtp(this._repository);

  TaskEither<Failure, LoginSuccess> call(
    int userId,
    String otpCode,
    OtpVerificationType verificationType,
  ) {
    if (verificationType case OtpVerificationType.emailVerification) {
      throw Exception('Use VerifyEmail usecase for email verification OTP');
    }
    return _repository.verifyOtp(userId, otpCode, verificationType);
  }
}
