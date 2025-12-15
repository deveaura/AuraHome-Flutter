import 'package:fpdart/fpdart.dart';

import '../../../../core/error/failure.dart';
import '../entities/sensor_reading.dart';
import '../repositories/device_repository.dart';

class SubscribeToSensor {
  final DeviceRepository _repository;

  SubscribeToSensor(this._repository);

  TaskEither<Failure, Stream<SensorReading>> call({
    required String mqttTopic,
    required String sensorId,
    required String sensorType,
    required String unit,
  }) {
    return _repository.subscribeToSensor(mqttTopic, sensorId, sensorType, unit);
  }
}
