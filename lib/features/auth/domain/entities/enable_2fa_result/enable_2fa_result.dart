import 'package:freezed_annotation/freezed_annotation.dart';

part 'enable_2fa_result.freezed.dart';

/// Domain entity representing the result of enabling 2FA
@freezed
abstract class Enable2faResult with _$Enable2faResult {
  /// Email method - 2FA is enabled immediately
  const factory Enable2faResult.emailEnabled({
    required String method,
    required String message,
  }) = Enable2faEmailEnabled;

  /// Authenticator app method - requires scanning QR and confirming with code
  const factory Enable2faResult.appSetupRequired({
    required String method,
    required String secret,
    required String qrCodeUrl,
    required List<String> recoveryCodes,
    required String message,
  }) = Enable2faAppSetupRequired;
}
