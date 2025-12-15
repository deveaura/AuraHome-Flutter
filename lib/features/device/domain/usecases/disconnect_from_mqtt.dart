import 'package:fpdart/fpdart.dart';

import '../../../../core/error/failure.dart';
import '../repositories/device_repository.dart';

class DisconnectFromMqtt {
  final DeviceRepository _repository;

  DisconnectFromMqtt(this._repository);

  TaskEither<Failure, void> call() {
    return _repository.disconnectFromMqtt();
  }
}
