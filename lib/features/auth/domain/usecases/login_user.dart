import 'package:fpdart/fpdart.dart';

import '../../../../core/error/failure.dart';
import '../entities/login_result/login_result.dart';
import '../repositories/auth_repository.dart';

class LoginUser {
  final AuthRepository repository;

  LoginUser(this.repository);

  TaskEither<Failure, LoginResult> call({
    required String email,
    required String password,
  }) {
    return repository.login(email, password);
  }
}
