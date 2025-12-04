part of 'auth_cubit.dart';

@freezed
abstract class AuthState with _$AuthState {
  const factory AuthState.initial() = _Initial;

  const factory AuthState.authLoading() = _AuthLoading;

  const factory AuthState.authenticated({
    required User user,
    required AuthTokens tokens,
  }) = _Authenticated;

  const factory AuthState.emailVerified({
    required User user,
    AuthTokens? tokens,
  }) = _EmailVerified;

  const factory AuthState.otpRequired({
    required OtpVerificationType verificationType,
    required int userId,
    required String email,
  }) = _OtpRequired;

  const factory AuthState.sendingOtpEmail() = _SendingOtpEmail;

  const factory AuthState.otpEmailSent({
    required OtpVerificationType verificationType,
    required int userId,
    required String email,
    required int coolDownSeconds,
  }) = _OtpEmailSent;

  const factory AuthState.otpResendCoolDown({required int remainingSeconds}) =
      _OtpResendCoolDown;

  const factory AuthState.authError(String message) = _AuthError;
}
