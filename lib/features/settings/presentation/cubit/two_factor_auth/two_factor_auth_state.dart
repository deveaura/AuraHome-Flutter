part of 'two_factor_auth_cubit.dart';

enum TwoFactorMethod { email, authenticator }

@freezed
class TwoFactorAuthState with _$TwoFactorAuthState {
  /// Initial state showing current 2FA status
  /// When 2FA is enabled, shows the toggle to disable
  /// When 2FA is disabled, shows method selection
  const factory TwoFactorAuthState.initial({
    required bool is2FAEnabled,
    String? currentMethod,
    String? userEmail,
  }) = _Initial;

  /// State for entering password to disable 2FA
  const factory TwoFactorAuthState.disablePasswordEntry({
    required String currentMethod,
  }) = _DisablePasswordEntry;

  /// State while disabling 2FA
  const factory TwoFactorAuthState.disabling({required String currentMethod}) =
      _Disabling;

  /// State after successfully disabling 2FA
  const factory TwoFactorAuthState.disableSuccess() = _DisableSuccess;

  const factory TwoFactorAuthState.methodSelection() = _MethodSelection;
  const factory TwoFactorAuthState.passwordVerification({
    required TwoFactorMethod selectedMethod,
  }) = _PasswordVerification;
  const factory TwoFactorAuthState.verifyingPassword({
    required TwoFactorMethod selectedMethod,
  }) = _VerifyingPassword;
  const factory TwoFactorAuthState.emailSetup({required String email}) =
      _EmailSetup;
  const factory TwoFactorAuthState.enablingEmail2FA({required String email}) =
      _EnablingEmail2FA;
  const factory TwoFactorAuthState.emailSetupSuccess({
    required String email,
    required String message,
  }) = _EmailSetupSuccess;
  const factory TwoFactorAuthState.authenticatorSetup({
    required String secretKey,
    required String qrCodeData,
    required List<String> recoveryCodes,
  }) = _AuthenticatorSetup;
  const factory TwoFactorAuthState.confirmingAuthenticator({
    required String secretKey,
  }) = _ConfirmingAuthenticator;
  const factory TwoFactorAuthState.authenticatorCodeEntry({
    required String secretKey,
    required List<String> recoveryCodes,
  }) = _AuthenticatorCodeEntry;
  const factory TwoFactorAuthState.verifyingAuthenticatorCode({
    required String secretKey,
    required List<String> recoveryCodes,
  }) = _VerifyingAuthenticatorCode;
  const factory TwoFactorAuthState.authenticatorSetupSuccess({
    required List<String> recoveryCodes,
    required String message,
  }) = _AuthenticatorSetupSuccess;

  /// State for showing backup codes after successful 2FA setup
  const factory TwoFactorAuthState.backupCodesView({
    required List<String> recoveryCodes,
  }) = _BackupCodesView;

  const factory TwoFactorAuthState.error({
    required TwoFactorMethod selectedMethod,
    required String message,
  }) = _Error;

  /// Error state for disable 2FA
  const factory TwoFactorAuthState.disableError({
    required String currentMethod,
    required String message,
  }) = _DisableError;
}
