import '../../../../core/services/mqtt_service.dart';
import '../../domain/entities/device_control_command.dart';
import '../../domain/entities/sensor_reading.dart';
import '../models/device_control_command_model/device_control_command_model.dart';

abstract class DeviceMqttDataSource {
  /// Connect to MQTT broker
  Future<bool> connect(String clientId);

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
  final MqttService _mqttService;

  DeviceMqttDataSourceImpl(this._mqttService);

  @override
  Future<bool> connect(String clientId) async {
    return await _mqttService.connect();
  }

  @override
  void disconnect() {
    _mqttService.disconnect();
  }

  @override
  Stream<SensorReading> subscribeToSensor({
    required String mqttTopic,
    required String sensorId,
    required String sensorType,
    required String unit,
  }) {
    _mqttService.subscribe(mqttTopic);

    return _mqttService.getMessagesForTopic(mqttTopic).map((payload) {
      // Expected payload format: {"value": 12.5, "timestamp": "2025-12-15T10:30:00Z"}
      // Or simplified: {"value": 12.5}
      final value = payload['value'] as num? ?? 0.0;
      final timestampStr = payload['timestamp'] as String?;

      DateTime timestamp;
      if (timestampStr != null) {
        try {
          timestamp = DateTime.parse(timestampStr);
        } catch (_) {
          timestamp = DateTime.now();
        }
      } else {
        timestamp = DateTime.now();
      }

      return SensorReading(
        sensorId: sensorId,
        type: sensorType,
        value: value.toDouble(),
        unit: unit,
        timestamp: timestamp,
      );
    });
  }

  @override
  void publishControlCommand({
    required String mqttTopic,
    required DeviceControlCommand command,
  }) {
    final model = DeviceControlCommandModel.fromEntity(command);
    _mqttService.publish(mqttTopic, model.toJson());
  }

  @override
  void unsubscribeFromTopic(String mqttTopic) {
    _mqttService.unsubscribe(mqttTopic);
  }

  @override
  Stream<bool> getConnectionStatus() {
    return _mqttService.connectionStream;
  }
}
