import '../entities/user/user.dart';
import '../repositories/auth_repository.dart';

class GetUser {
  final AuthRepository repository;

  GetUser(this.repository);

  Future<User?> call() {
    return repository.getUser();
  }
}
