import 'package:fpdart/fpdart.dart';

import '../../../../core/error/failure.dart';
import '../entities/auth_tokens.dart';
import '../entities/registration_data.dart';
import '../repositories/auth_repository.dart';

class RegisterUser {
  final AuthRepository repository;

  RegisterUser(this.repository);

  TaskEither<Failure, AuthTokens> call({required RegistrationData data}) {
    return repository.register(data);
  }
}
