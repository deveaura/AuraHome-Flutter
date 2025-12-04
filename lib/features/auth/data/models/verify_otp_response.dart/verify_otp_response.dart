import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../domain/entities/otp_result/otp_result.dart';

part 'verify_otp_response.freezed.dart';
part 'verify_otp_response.g.dart';

@freezed
abstract class VerifyOtpResponse with _$VerifyOtpResponse {
  @JsonSerializable(explicitToJson: true)
  const factory VerifyOtpResponse({
    required bool success,
    required String message,
    required DataModel data,
  }) = _VerifyOtpResponse;

  const VerifyOtpResponse._();

  factory VerifyOtpResponse.fromJson(Map<String, dynamic> json) =>
      _$VerifyOtpResponseFromJson(json);

  OtpResult toEntity() {
    return OtpResult(
      isVerified: success,
      message: message,
      passwordResetToken: data.passwordResetToken,
    );
  }
}

@freezed
abstract class DataModel with _$DataModel {
  const factory DataModel({required String passwordResetToken}) = _DataModel;

  const DataModel._();

  factory DataModel.fromJson(Map<String, dynamic> json) =>
      _$DataModelFromJson(json);
}
