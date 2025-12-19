import '../../../../core/services/mqtt_service.dart';
import '../../../../core/utilities/logger.dart';
import '../../domain/entities/device_control_command.dart';
import '../../domain/entities/sensor_reading.dart';
import '../models/device_control_command_model/device_control_command_model.dart';

abstract class DeviceMqttDataSource {
  /// Connect to MQTT broker
  Future<bool> connect(String clientId, String username, String password);

  /// Disconnect from MQTT broker
  void disconnect();

  /// Subscribe to a sensor topic and get readings stream
  Stream<SensorReading> subscribeToSensor({
    required String mqttTopic,
    required String sensorId,
    required String sensorType,
    required String unit,
  });

  /// Publish a control command to a device
  void publishControlCommand({
    required String mqttTopic,
    required DeviceControlCommand command,
  });

  /// Unsubscribe from a topic
  void unsubscribeFromTopic(String mqttTopic);

  /// Get MQTT connection status stream
  Stream<bool> getConnectionStatus();
}

class DeviceMqttDataSourceImpl implements DeviceMqttDataSource {
  MqttService? _mqttService;

  DeviceMqttDataSourceImpl();

  @override
  Future<bool> connect(
    String clientId,
    String username,
    String password,
  ) async {
    _mqttService = MqttService(
      clientId: clientId,
      username: username,
      password: password,
    );
    return await _mqttService!.connect();
  }

  @override
  void disconnect() {
    _mqttService?.disconnect();
  }

  @override
  Stream<SensorReading> subscribeToSensor({
    required String mqttTopic,
    required String sensorId,
    required String sensorType,
    required String unit,
  }) {
    logger.info(
      '[DeviceMqttDataSource] Subscribing to topic: $mqttTopic for sensor: $sensorId',
    );
    _mqttService!.subscribe(mqttTopic);

    return _mqttService!.getMessagesForTopic(mqttTopic).map((payloadString) {
      logger.fine(
        '[DeviceMqttDataSource] Received message on $mqttTopic: $payloadString',
      );
      // Expected payload format: raw number string like "470" or "23.5"
      double value;
      try {
        value = double.parse(payloadString.trim());
        logger.fine('[DeviceMqttDataSource] Parsed value: $value');
      } catch (e) {
        logger.warning(
          '[DeviceMqttDataSource] Failed to parse "$payloadString": $e',
        );
        // If parsing fails, default to 0.0
        value = 0.0;
      }

      return SensorReading(
        sensorId: sensorId,
        type: sensorType,
        value: value,
        unit: unit,
        timestamp: DateTime.now(),
      );
    });
  }

  @override
  void publishControlCommand({
    required String mqttTopic,
    required DeviceControlCommand command,
  }) {
    final model = DeviceControlCommandModel.fromEntity(command);
    _mqttService!.publish(mqttTopic, model.toPayload());
  }

  @override
  void unsubscribeFromTopic(String mqttTopic) {
    _mqttService?.unsubscribe(mqttTopic);
  }

  @override
  Stream<bool> getConnectionStatus() {
    return _mqttService?.connectionStream ?? Stream.value(false);
  }
}
