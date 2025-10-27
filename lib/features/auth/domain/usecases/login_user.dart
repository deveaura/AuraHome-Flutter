import 'package:fpdart/fpdart.dart';

import '../../../../core/error/failure.dart';
import '../entities/auth_tokens.dart';
import '../repositories/auth_repository.dart';

class LoginUser {
  final AuthRepository repository;

  LoginUser(this.repository);

  TaskEither<Failure, AuthTokens> call({
    required String mobileNumber,
    required String password,
  }) {
    return repository.login(mobileNumber: mobileNumber, password: password);
  }
}
