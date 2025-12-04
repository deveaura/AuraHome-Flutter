import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../domain/entities/enable_2fa_result/enable_2fa_result.dart';

part 'enable_2fa_response.freezed.dart';

/// Response model for the enable 2FA endpoint.
/// This endpoint has two different response types based on the method:
/// - Email method: Simple success with message
/// - App method: Returns secret, QR code, and recovery codes for setup
@freezed
abstract class Enable2faResponse with _$Enable2faResponse {
  /// Email method response - 2FA is enabled immediately
  const factory Enable2faResponse.email({
    required String method,
    required String message,
  }) = Enable2faEmailResponse;

  /// Authenticator app method response - requires confirmation step
  const factory Enable2faResponse.app({
    required String method,
    required String secret,
    required String qrCodeUrl,
    required List<String> recoveryCodes,
    required String message,
    required bool requiresConfirmation,
  }) = Enable2faAppResponse;

  const Enable2faResponse._();

  factory Enable2faResponse.fromJson(Map<String, dynamic> json) {
    final data = json['data'] as Map<String, dynamic>;
    final method = data['method'] as String;

    if (method == 'email') {
      return Enable2faResponse.email(
        method: method,
        message: data['message'] as String,
      );
    } else {
      // App method
      return Enable2faResponse.app(
        method: method,
        secret: data['secret'] as String,
        qrCodeUrl: data['qr_code_url'] as String,
        recoveryCodes: (data['recovery_codes'] as List<dynamic>)
            .map((e) => e as String)
            .toList(),
        message: data['message'] as String,
        requiresConfirmation: data['requires_confirmation'] as bool,
      );
    }
  }

  /// Convert model to domain entity
  Enable2faResult toEntity() {
    return when(
      email: (method, message) =>
          Enable2faResult.emailEnabled(method: method, message: message),
      app:
          (
            method,
            secret,
            qrCodeUrl,
            recoveryCodes,
            message,
            requiresConfirmation,
          ) => Enable2faResult.appSetupRequired(
            method: method,
            secret: secret,
            qrCodeUrl: qrCodeUrl,
            recoveryCodes: recoveryCodes,
            message: message,
          ),
    );
  }
}
