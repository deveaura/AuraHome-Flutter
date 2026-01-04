import 'package:fpdart/fpdart.dart';
import '../../../../core/error/failure.dart';
import '../entities/device_limit/device_limit.dart';
import '../entities/subscription/subscription.dart';
import '../entities/subscription_plan/subscription_plan.dart';

abstract class SubscriptionRepository {
  TaskEither<Failure, List<SubscriptionPlan>> getAvailablePlans();
  TaskEither<Failure, Subscription> getCurrentSubscription();
  TaskEither<Failure, List<Subscription>> getSubscriptionHistory();
  TaskEither<Failure, String> cancelSubscription(String password);
  TaskEither<Failure, DeviceLimit> checkDeviceLimit();
}
