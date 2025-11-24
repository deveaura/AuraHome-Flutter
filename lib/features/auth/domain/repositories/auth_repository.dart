import 'package:fpdart/fpdart.dart';

import '../../../../core/error/failure.dart';
import '../entities/auth_tokens/auth_tokens.dart';
import '../entities/login_result/login_result.dart';
import '../entities/user/user.dart';
import '../entities/verify_email_result/verify_email_result.dart';

abstract class AuthRepository {
  TaskEither<Failure, LoginResult> login(String email, String password);

  TaskEither<Failure, int> sendVerificationEmail(String email);

  TaskEither<Failure, VerifyEmailResult> verifyEmail(int userId, String otp);

  TaskEither<Failure, LoginSuccess> verifyOtp(
    int userId,
    String code,
    OtpVerificationType verificationType,
  );

  TaskEither<Failure, AuthTokens> refreshToken();

  /// Logs out the current user from the current device.
  TaskEither<Failure, void> logout();

  /// Logs out the current user from all other devices except the current one.
  TaskEither<Failure, void> logoutAll();

  /// Logs out the current user from all devices including the current one.
  TaskEither<Failure, void> logoutEverywhere();

  Future<String?> getAccessToken();

  Future<String?> getRefreshToken();

  Future<void> clearTokens();

  Future<User?> getUser();
}
