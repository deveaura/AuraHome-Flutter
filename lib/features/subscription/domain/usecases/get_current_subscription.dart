import 'package:fpdart/fpdart.dart';
import '../../../../core/error/failure.dart';
import '../entities/subscription/subscription.dart';
import '../repositories/subscription_repository.dart';

class GetCurrentSubscription {
  final SubscriptionRepository _repository;

  GetCurrentSubscription(this._repository);

  TaskEither<Failure, Subscription> call() {
    return _repository.getCurrentSubscription();
  }
}
