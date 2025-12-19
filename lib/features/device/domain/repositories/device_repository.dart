import 'package:fpdart/fpdart.dart';

import '../../../../core/error/failure.dart';
import '../entities/device_control_command.dart';
import '../entities/sensor_reading.dart';

abstract class DeviceRepository {
  TaskEither<Failure, void> updateDeviceLocation(
    int deviceId,
    String newLocation,
  );

  /// Connect to MQTT broker
  TaskEither<Failure, bool> connectToMqtt(
    String clientId,
    String username,
    String password,
  );

  /// Disconnect from MQTT broker
  TaskEither<Failure, void> disconnectFromMqtt();

  /// Subscribe to a sensor topic and get readings stream
  TaskEither<Failure, Stream<SensorReading>> subscribeToSensor(
    String mqttTopic,
    String sensorId,
    String sensorType,
    String unit,
  );

  /// Publish a control command to a device
  TaskEither<Failure, void> publishControlCommand(
    String mqttTopic,
    DeviceControlCommand command,
  );

  /// Unsubscribe from a topic
  TaskEither<Failure, void> unsubscribeFromTopic(String mqttTopic);

  /// Get MQTT connection status stream
  Stream<bool> getMqttConnectionStatus();
}
