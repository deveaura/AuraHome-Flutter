import 'package:fpdart/fpdart.dart';

import '../../../../core/error/failure.dart';
import '../values/logout_type.dart';
import '../repositories/auth_repository.dart';

class LogoutUser {
  final AuthRepository _repository;

  LogoutUser(this._repository);

  TaskEither<Failure, void> call(LogoutType type) {
    return switch (type) {
      LogoutType.currentDevice => _repository.logout(),
      LogoutType.allOtherDevices => _repository.logoutAll(),
      LogoutType.allDevices => _repository.logoutEverywhere(),
    };
  }
}
