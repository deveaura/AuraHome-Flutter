import 'package:fpdart/fpdart.dart';

import '../../../../core/error/failure.dart';
import '../entities/auth_tokens.dart';
import '../entities/registration_data.dart';

abstract class AuthRepository {
  TaskEither<Failure, AuthTokens> register(RegistrationData data);

  TaskEither<Failure, AuthTokens> login({
    required String mobileNumber,
    required String password,
  });

  Future<String?> getAccessToken();

  Future<String?> getRefreshToken();

  Future<void> clearTokens();

  TaskEither<Failure, AuthTokens> refreshToken();

  TaskEither<Failure, void> logout();
}
