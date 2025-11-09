import 'package:fpdart/fpdart.dart';

import '../../../../core/error/failure.dart';
import '../entities/auth_tokens/auth_tokens.dart';
import '../repositories/auth_repository.dart';

class RefreshTokens {
  final AuthRepository _repository;

  RefreshTokens(this._repository);

  TaskEither<Failure, AuthTokens> call() {
    return _repository.refreshToken();
  }
}
