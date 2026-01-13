import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../domain/entities/user/user.dart';

part 'user_model.freezed.dart';
part 'user_model.g.dart';

@freezed
abstract class UserModel with _$UserModel {
  const factory UserModel({
    required int id,
    required String name,
    required String username,
    required String email,
    required String phone,
    required String address,
    required List<String> roles,
    required List<String> permissions,
    required bool twoFactorEnabled,
    required String? twoFactorMethod,
    required bool requiresPasswordChange,
    required String mqttUsername,
    required String mqttPassword,
    required bool isSubscribed,
    required String? emailVerifiedAt,
    required String createdAt,
    required String updatedAt,
  }) = _UserModel;

  const UserModel._();

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);

  /// Convert model to domain entity
  User toEntity() => User(
    id: id,
    name: name,
    username: username,
    email: email,
    phone: phone,
    address: address,
    roles: roles,
    permissions: permissions,
    twoFactorEnabled: twoFactorEnabled,
    twoFactorMethod: twoFactorMethod,
    requiresPasswordChange: requiresPasswordChange,
    mqttUsername: mqttUsername,
    mqttPassword: mqttPassword,
    isSubscribed: isSubscribed,
    createdAt: DateTime.parse(createdAt),
  );
}
