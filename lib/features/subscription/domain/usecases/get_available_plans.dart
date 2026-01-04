import 'package:fpdart/fpdart.dart';
import '../../../../core/error/failure.dart';
import '../entities/subscription_plan/subscription_plan.dart';
import '../repositories/subscription_repository.dart';

class GetAvailablePlans {
  final SubscriptionRepository _repository;

  GetAvailablePlans(this._repository);

  TaskEither<Failure, List<SubscriptionPlan>> call() {
    return _repository.getAvailablePlans();
  }
}
