import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../../../../core/constants/app_preferences.dart';
import '../models/auth_tokens_model/auth_tokens_model.dart';
import '../models/user_model/user_model.dart';

abstract class AuthLocalDataSource {
  Future<void> cacheUser({required UserModel user});
  Future<UserModel?> getCachedUser();
  Future<void> updateCachedUser2FAStatus({
    required bool twoFactorEnabled,
    String? twoFactorMethod,
  });
  Future<void> updateCachedUserSubscriptionStatus({required bool isSubscribed});
  Future<void> cacheTokens({required AuthTokensModel authTokens});
  Future<String?> getAccessToken();
  Future<String?> getRefreshToken();
  Future<void> clearTokens();
  Future<void> clearUser();
  Future<void> clearAll();
}

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  AuthLocalDataSourceImpl(this.secureStorage);

  final FlutterSecureStorage secureStorage;

  UserModel? _cachedUser;
  String? _cachedAccess;
  String? _cachedRefresh;

  @override
  Future<void> cacheUser({required UserModel user}) async {
    _cachedUser = user;
    await secureStorage.write(
      key: SecurePreferences.user,
      value: jsonEncode(user.toJson()),
    );
  }

  @override
  Future<UserModel?> getCachedUser() async {
    if (_cachedUser != null) return _cachedUser;
    final userRowJson = await secureStorage.read(key: SecurePreferences.user);
    if (userRowJson == null) return null;
    _cachedUser = UserModel.fromJson(jsonDecode(userRowJson));
    return _cachedUser;
  }

  @override
  Future<void> updateCachedUser2FAStatus({
    required bool twoFactorEnabled,
    String? twoFactorMethod,
  }) async {
    final currentUser = await getCachedUser();
    if (currentUser == null) return;

    final updatedUser = currentUser.copyWith(
      twoFactorEnabled: twoFactorEnabled,
      twoFactorMethod: twoFactorMethod,
    );
    await cacheUser(user: updatedUser);
  }

  @override
  Future<void> updateCachedUserSubscriptionStatus({
    required bool isSubscribed,
  }) async {
    final currentUser = await getCachedUser();
    if (currentUser == null) return;

    final updatedUser = currentUser.copyWith(isSubscribed: isSubscribed);
    await cacheUser(user: updatedUser);
  }

  @override
  Future<void> cacheTokens({required AuthTokensModel authTokens}) async {
    _cachedAccess = authTokens.accessToken;
    _cachedRefresh = authTokens.refreshToken;
    await secureStorage.write(
      key: SecurePreferences.accessToken,
      value: authTokens.accessToken,
    );
    await secureStorage.write(
      key: SecurePreferences.refreshToken,
      value: authTokens.refreshToken,
    );
  }

  @override
  Future<String?> getAccessToken() async {
    if (_cachedAccess != null) return _cachedAccess;
    _cachedAccess = await secureStorage.read(
      key: SecurePreferences.accessToken,
    );
    return _cachedAccess;
  }

  @override
  Future<String?> getRefreshToken() async {
    if (_cachedRefresh != null) return _cachedRefresh;
    _cachedRefresh = await secureStorage.read(
      key: SecurePreferences.refreshToken,
    );
    return _cachedRefresh;
  }

  @override
  Future<void> clearTokens() async {
    _cachedAccess = null;
    _cachedRefresh = null;
    await secureStorage.delete(key: SecurePreferences.accessToken);
    await secureStorage.delete(key: SecurePreferences.refreshToken);
  }

  @override
  Future<void> clearUser() async {
    _cachedUser = null;
    await secureStorage.delete(key: SecurePreferences.user);
  }

  @override
  Future<void> clearAll() async {
    await clearTokens();
    await clearUser();
  }
}
