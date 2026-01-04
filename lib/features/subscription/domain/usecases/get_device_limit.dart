import 'package:fpdart/fpdart.dart';

import '../../../../core/error/failure.dart';
import '../entities/device_limit/device_limit.dart';
import '../repositories/subscription_repository.dart';

class GetDeviceLimit {
  final SubscriptionRepository _repository;

  GetDeviceLimit(this._repository);

  TaskEither<Failure, DeviceLimit> call() {
    return _repository.checkDeviceLimit();
  }
}
