import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../domain/entities/login_result/login_result.dart';
import '../auth_tokens_model/auth_tokens_model.dart';
import '../user_model/user_model.dart';

part 'login_response_model.freezed.dart';

@freezed
abstract class LoginResponseModel with _$LoginResponseModel {
  const factory LoginResponseModel.success({
    required UserModel user,
    required AuthTokensModel tokens,
  }) = LoginSuccessModel;

  const factory LoginResponseModel.twoFactorRequired({
    required bool requires2fa,
    required String twoFactorMethod,
    required int userId,
    required String message,
  }) = TwoFactorRequiredModel;

  const factory LoginResponseModel.emailVerificationRequired({
    required bool requiresEmailVerification,
    required int userId,
    required String message,
  }) = EmailVerificationRequired;

  const LoginResponseModel._();

  factory LoginResponseModel.fromJson(Map<String, dynamic> json) {
    // Check which type of response we have
    final data = json['data'] as Map<String, dynamic>;
    if (data.containsKey('requires_email_verification') &&
        data['requires_email_verification'] == true) {
      // Email verification required response
      return LoginResponseModel.emailVerificationRequired(
        requiresEmailVerification: data['requires_email_verification'] as bool,
        userId: data['user_id'] as int,
        message: data['message'] as String,
      );
    } else if (data.containsKey('requires_2fa') &&
        data['requires_2fa'] == true) {
      // 2FA required response
      return LoginResponseModel.twoFactorRequired(
        requires2fa: data['requires_2fa'] as bool,
        twoFactorMethod: data['two_factor_method'] as String,
        userId: data['user_id'] as int,
        message: data['message'] as String,
      );
    } else {
      // Success response with tokens
      return LoginResponseModel.success(
        user: UserModel.fromJson(data['user'] as Map<String, dynamic>),
        tokens: AuthTokensModel.fromJson(
          data['tokens'] as Map<String, dynamic>,
        ),
      );
    }
  }

  /// Convert model to domain entity
  LoginResult toEntity() {
    return when(
      success: (user, tokens) => LoginResult.authenticated(
        user: user.toEntity(),
        tokens: tokens.toEntity(),
      ),
      twoFactorRequired: (requires2fa, method, userId, message) =>
          LoginResult.twoFactorRequired(
            userId: userId,
            twoFactorMethod: method,
            message: message,
          ),
      emailVerificationRequired: (requiresEmailVerification, userId, message) =>
          LoginResult.emailVerificationRequired(
            userId: userId,
            message: message,
          ),
    );
  }
}
