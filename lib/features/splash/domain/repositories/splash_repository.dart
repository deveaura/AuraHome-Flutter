import 'package:fpdart/fpdart.dart';

import '../../../../core/error/failure.dart';
import '../entities/subscription_status.dart';

abstract class SplashRepository {
  TaskEither<Failure, void> checkServerHealth();
  TaskEither<Failure, SubscriptionStatus> getSubscriptionStatus();
}
