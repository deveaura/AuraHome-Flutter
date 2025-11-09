import 'package:freezed_annotation/freezed_annotation.dart';

import '../auth_tokens/auth_tokens.dart';
import '../user/user.dart';

part 'login_result.freezed.dart';

/// Domain entity representing the result of a login attempt
@freezed
abstract class LoginResult with _$LoginResult {
  /// Successful login with user data and authentication tokens
  const factory LoginResult.authenticated({
    required User user,
    required AuthTokens tokens,
  }) = LoginSuccess;

  /// Two-factor authentication is required
  const factory LoginResult.twoFactorRequired({
    required int userId,
    required String twoFactorMethod,
    required String message,
  }) = TwoFactorRequired;

  const factory LoginResult.emailVerificationRequired({
    required int userId,
    required String message,
  }) = EmailVerificationRequired;
}

enum OtpVerificationType {
  emailVerification,
  email2FA,
  authenticator2FA,
  recoveryCode,
}
