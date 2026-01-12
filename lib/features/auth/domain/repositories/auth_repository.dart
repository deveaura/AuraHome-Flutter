import 'package:fpdart/fpdart.dart';

import '../../../../core/error/failure.dart';
import '../entities/auth_tokens/auth_tokens.dart';
import '../entities/enable_2fa_result/enable_2fa_result.dart';
import '../entities/login_result/login_result.dart';
import '../entities/otp_result/otp_result.dart';
import '../entities/user/user.dart';

abstract class AuthRepository {
  TaskEither<Failure, LoginResult> login(String email, String password);

  TaskEither<Failure, int> sendVerificationEmail(String email);

  TaskEither<Failure, LoginSuccess> verifyEmail(int userId, String otp);

  TaskEither<Failure, LoginSuccess> verify2fa(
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

  TaskEither<Failure, void> changePassword(
    String oldPassword,
    String newPassword,
    String newPasswordConfirmation,
  );

  TaskEither<Failure, int> forgotPassword(String email);

  TaskEither<Failure, void> resetPassword(
    String token,
    String newPassword,
    String newPasswordConfirmation,
  );

  TaskEither<Failure, OtpResult> verifyOtp(int userId, String otp);

  /// Enable two-factor authentication
  /// [method] can be 'email' or 'app'
  TaskEither<Failure, Enable2faResult> enable2fa(
    String method,
    String password,
  );

  /// Confirm 2FA setup for authenticator app method
  TaskEither<Failure, void> confirm2fa(String code);

  /// Disable two-factor authentication
  TaskEither<Failure, void> disable2fa(String password);

  /// Update the cached user's 2FA status
  Future<void> updateCachedUser2FAStatus({
    required bool twoFactorEnabled,
    String? twoFactorMethod,
  });

  /// Update the cached user's subscription status
  Future<void> updateCachedUserSubscriptionStatus({required bool isSubscribed});

  /// Update the FCM token on the backend
  TaskEither<Failure, void> updateFcmToken(String fcmToken);
}
