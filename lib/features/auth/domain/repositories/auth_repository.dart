import 'package:fpdart/fpdart.dart';

import '../../../../core/error/failure.dart';
import '../entities/auth_tokens.dart';

abstract class AuthRepository {
  TaskEither<Failure, AuthTokens> login({
    required String email,
    required String password,
  });

  Future<String?> getAccessToken();

  Future<String?> getRefreshToken();

  Future<void> clearTokens();

  TaskEither<Failure, AuthTokens> refreshToken();

  TaskEither<Failure, void> logout();
}
