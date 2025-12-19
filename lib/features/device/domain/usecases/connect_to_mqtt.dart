import 'package:fpdart/fpdart.dart';

import '../../../../core/error/failure.dart';
import '../repositories/device_repository.dart';

class ConnectToMqtt {
  final DeviceRepository _repository;

  ConnectToMqtt(this._repository);

  TaskEither<Failure, bool> call(
    String clientId,
    String username,
    String password,
  ) {
    return _repository.connectToMqtt(clientId, username, password);
  }
}
