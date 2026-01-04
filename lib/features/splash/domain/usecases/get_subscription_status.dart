import 'package:fpdart/fpdart.dart';

import '../../../../core/error/failure.dart';
import '../entities/subscription_status.dart';
import '../repositories/splash_repository.dart';

class GetSubscriptionStatus {
  final SplashRepository _repository;

  GetSubscriptionStatus(this._repository);

  TaskEither<Failure, SubscriptionStatus> call() {
    return _repository.getSubscriptionStatus();
  }
}
