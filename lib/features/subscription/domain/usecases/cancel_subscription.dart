import 'package:fpdart/fpdart.dart';
import '../../../../core/error/failure.dart';
import '../repositories/subscription_repository.dart';

class CancelSubscription {
  final SubscriptionRepository _repository;

  CancelSubscription(this._repository);

  TaskEither<Failure, String> call(String password) {
    return _repository.cancelSubscription(password);
  }
}
