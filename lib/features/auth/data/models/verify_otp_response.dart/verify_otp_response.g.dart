// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'verify_otp_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_VerifyOtpResponse _$VerifyOtpResponseFromJson(Map<String, dynamic> json) =>
    _VerifyOtpResponse(
      success: json['success'] as bool,
      message: json['message'] as String,
      data: DataModel.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$VerifyOtpResponseToJson(_VerifyOtpResponse instance) =>
    <String, dynamic>{
      'success': instance.success,
      'message': instance.message,
      'data': instance.data.toJson(),
    };

_DataModel _$DataModelFromJson(Map<String, dynamic> json) =>
    _DataModel(passwordResetToken: json['password_reset_token'] as String);

Map<String, dynamic> _$DataModelToJson(_DataModel instance) =>
    <String, dynamic>{'password_reset_token': instance.passwordResetToken};
