part of 'device_cubit.dart';

@freezed
abstract class DeviceState with _$DeviceState {
  const factory DeviceState.initial() = _Initial;

  const factory DeviceState.updatingLocation() = _UpdatingLocation;
  const factory DeviceState.updatedLocation() = _UpdatedLocation;
  const factory DeviceState.errorUpdatingLocation(String message) =
      _ErrorUpdatingLocation;

  // MQTT Connection States
  const factory DeviceState.mqttConnecting() = _MqttConnecting;
  const factory DeviceState.mqttConnected() = _MqttConnected;
  const factory DeviceState.mqttDisconnected() = _MqttDisconnected;
  const factory DeviceState.mqttError(String message) = _MqttError;

  // Sensor Reading States
  const factory DeviceState.sensorReadingReceived({
    required String sensorId,
    required SensorReading reading,
  }) = _SensorReadingReceived;

  // Device Control States
  const factory DeviceState.controlCommandSent() = _ControlCommandSent;
  const factory DeviceState.controlCommandError(String message) =
      _ControlCommandError;
}
