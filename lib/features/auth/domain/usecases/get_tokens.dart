import '../repositories/auth_repository.dart';

class GetTokens {
  final AuthRepository _repository;

  GetTokens(this._repository);

  Future<String?> accessToken() {
    return _repository.getAccessToken();
  }

  Future<String?> refreshToken() {
    return _repository.getRefreshToken();
  }

  Future<void> clearTokens() {
    return _repository.clearTokens();
  }
}
