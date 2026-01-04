import 'package:fpdart/fpdart.dart';

import '../../../../core/error/failure.dart';
import '../repositories/splash_repository.dart';

class CheckServerHealth {
  final SplashRepository _repository;

  const CheckServerHealth(this._repository);

  TaskEither<Failure, void> call() {
    return _repository.checkServerHealth();
  }
}
