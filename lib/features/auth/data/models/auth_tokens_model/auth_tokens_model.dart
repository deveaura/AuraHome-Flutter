import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../domain/entities/auth_tokens/auth_tokens.dart';

part 'auth_tokens_model.freezed.dart';
part 'auth_tokens_model.g.dart';

@freezed
abstract class AuthTokensModel with _$AuthTokensModel {
  const factory AuthTokensModel({
    required String accessToken,
    required DateTime expiresAt,
    required String? refreshToken,
    required DateTime? refreshExpiresAt,
  }) = _AuthTokensModel;

  const AuthTokensModel._();

  factory AuthTokensModel.fromJson(Map<String, dynamic> json) =>
      _$AuthTokensModelFromJson(json);

  String toJsonString() => json.encode(toJson());

  AuthTokens toEntity() => AuthTokens(
    accessToken: accessToken,
    expiresAt: expiresAt,
    refreshToken: refreshToken,
    refreshExpiresAt: refreshExpiresAt,
  );
}
