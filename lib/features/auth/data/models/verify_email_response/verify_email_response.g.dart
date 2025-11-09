// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'verify_email_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_VerifyEmailResponse _$VerifyEmailResponseFromJson(Map<String, dynamic> json) =>
    _VerifyEmailResponse(
      user: UserModel.fromJson(json['user'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$VerifyEmailResponseToJson(
  _VerifyEmailResponse instance,
) => <String, dynamic>{'user': instance.user.toJson()};
