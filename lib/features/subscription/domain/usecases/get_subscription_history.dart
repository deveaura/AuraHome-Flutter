import 'package:fpdart/fpdart.dart';
import '../../../../core/error/failure.dart';
import '../entities/subscription/subscription.dart';
import '../repositories/subscription_repository.dart';

class GetSubscriptionHistory {
  final SubscriptionRepository _repository;

  GetSubscriptionHistory(this._repository);

  TaskEither<Failure, List<Subscription>> call() {
    return _repository.getSubscriptionHistory();
  }
}
