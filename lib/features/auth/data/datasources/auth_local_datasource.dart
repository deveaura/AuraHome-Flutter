import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../../../../core/constants/app_preferences.dart';
import '../models/auth_tokens_model/auth_tokens_model.dart';

abstract class AuthLocalDataSource {
  Future<void> cacheTokens({required AuthTokensModel authTokens});
  Future<String?> getAccessToken();
  Future<String?> getRefreshToken();
  Future<void> clearTokens();
}

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  final FlutterSecureStorage secureStorage;
  String? _cachedAccess;
  String? _cachedRefresh;

  AuthLocalDataSourceImpl(this.secureStorage);

  @override
  Future<void> cacheTokens({required AuthTokensModel authTokens}) async {
    _cachedAccess = authTokens.accessToken;
    _cachedRefresh = authTokens.refreshToken;
    await secureStorage.write(
      key: SecurePreferences.accessToken,
      value: authTokens.accessToken,
    );
    if (authTokens.refreshToken != null) {
      await secureStorage.write(
        key: SecurePreferences.refreshToken,
        value: authTokens.refreshToken,
      );
    }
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
}
