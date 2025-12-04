part of 'forgot_password_cubit.dart';

@freezed
abstract class ForgotPasswordState with _$ForgotPasswordState {
  const factory ForgotPasswordState.initial() = _Initial;

  const factory ForgotPasswordState.loading() = _Loading;

  /// OTP email sent successfully, navigate to OTP verification
  const factory ForgotPasswordState.otpSent({
    required String email,
    required int userId,
  }) = _OtpSent;

  /// OTP verified successfully, navigate to reset password with token
  const factory ForgotPasswordState.otpVerified({
    required String passwordResetToken,
  }) = _OtpVerified;

  /// Password reset successfully, navigate to login
  const factory ForgotPasswordState.passwordResetSuccess() =
      _PasswordResetSuccess;

  const factory ForgotPasswordState.error(String message) = _Error;
}
