import 'package:fpdart/fpdart.dart';

import '../../../../core/error/failure.dart';
import '../entities/device_control_command.dart';
import '../repositories/device_repository.dart';

class PublishControlCommand {
  final DeviceRepository _repository;

  PublishControlCommand(this._repository);

  TaskEither<Failure, void> call({
    required String mqttTopic,
    required DeviceControlCommand command,
  }) {
    return _repository.publishControlCommand(mqttTopic, command);
  }
}
