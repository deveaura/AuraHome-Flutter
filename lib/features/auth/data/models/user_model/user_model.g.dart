// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserModel _$UserModelFromJson(Map<String, dynamic> json) => _UserModel(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  username: json['username'] as String,
  email: json['email'] as String,
  phone: json['phone'] as String,
  address: json['address'] as String,
  roles: (json['roles'] as List<dynamic>).map((e) => e as String).toList(),
  permissions: (json['permissions'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  twoFactorEnabled: json['two_factor_enabled'] as bool,
  twoFactorMethod: json['two_factor_method'] as String?,
  requiresPasswordChange: json['requires_password_change'] as bool,
  mqttUsername: json['mqtt_username'] as String,
  mqttPassword: json['mqtt_password'] as String,
  isSubscribed: json['is_subscribed'] as bool,
  emailVerifiedAt: json['email_verified_at'] as String?,
  createdAt: json['created_at'] as String,
  updatedAt: json['updated_at'] as String,
);

Map<String, dynamic> _$UserModelToJson(_UserModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'username': instance.username,
      'email': instance.email,
      'phone': instance.phone,
      'address': instance.address,
      'roles': instance.roles,
      'permissions': instance.permissions,
      'two_factor_enabled': instance.twoFactorEnabled,
      'two_factor_method': instance.twoFactorMethod,
      'requires_password_change': instance.requiresPasswordChange,
      'mqtt_username': instance.mqttUsername,
      'mqtt_password': instance.mqttPassword,
      'is_subscribed': instance.isSubscribed,
      'email_verified_at': instance.emailVerifiedAt,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
    };
