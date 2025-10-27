// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_tokens_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AuthTokensModel _$AuthTokensModelFromJson(Map<String, dynamic> json) =>
    _AuthTokensModel(
      accessToken: json['access_token'] as String,
      expiresIn: DateTime.parse(json['expires_in'] as String),
      refreshToken: json['refresh_token'] as String?,
      refreshExpiresIn: json['refresh_expires_in'] == null
          ? null
          : DateTime.parse(json['refresh_expires_in'] as String),
    );

Map<String, dynamic> _$AuthTokensModelToJson(_AuthTokensModel instance) =>
    <String, dynamic>{
      'access_token': instance.accessToken,
      'expires_in': instance.expiresIn.toIso8601String(),
      'refresh_token': instance.refreshToken,
      'refresh_expires_in': instance.refreshExpiresIn?.toIso8601String(),
    };
