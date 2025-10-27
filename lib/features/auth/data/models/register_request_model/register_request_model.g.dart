// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'register_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RegisterRequestModel _$RegisterRequestModelFromJson(
  Map<String, dynamic> json,
) => _RegisterRequestModel(
  fullName: json['full_name'] as String,
  email: json['email'] as String,
  schoolName: json['school_name'] as String,
  gender: json['Gender'] as String,
  mobileNumber: json['mobile_number'] as String,
  password: json['password'] as String,
  description: json['description'] as String,
);

Map<String, dynamic> _$RegisterRequestModelToJson(
  _RegisterRequestModel instance,
) => <String, dynamic>{
  'full_name': instance.fullName,
  'email': instance.email,
  'school_name': instance.schoolName,
  'Gender': instance.gender,
  'mobile_number': instance.mobileNumber,
  'password': instance.password,
  'description': instance.description,
};
