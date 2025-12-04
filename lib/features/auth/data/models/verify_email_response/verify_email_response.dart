import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../domain/entities/verify_email_result/verify_email_result.dart';
import '../auth_tokens_model/auth_tokens_model.dart';
import '../user_model/user_model.dart';

part 'verify_email_response.freezed.dart';
part 'verify_email_response.g.dart';

@freezed
abstract class VerifyEmailResponse with _$VerifyEmailResponse {
  @JsonSerializable(explicitToJson: true)
  const factory VerifyEmailResponse({
    required UserModel user,
    required AuthTokensModel tokens,
  }) = _VerifyEmailResponse;

  const VerifyEmailResponse._();

  factory VerifyEmailResponse.fromJson(Map<String, dynamic> json) =>
      _$VerifyEmailResponseFromJson(json);

  VerifyEmailResult toEntity() {
    return VerifyEmailResult(user: user.toEntity(), tokens: tokens.toEntity());
  }
}
