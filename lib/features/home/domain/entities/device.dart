import '../../../../shared/domain/values/device_type.dart';
import 'device_control.dart';
import 'device_sensor.dart';

class Device {
  final int id;
  final String location;
  final DeviceType type;
  final String deviceToken;
  final List<DeviceControl> controls;
  final List<DeviceSensor> sensors;
  final DateTime createdAt;
  final DateTime updatedAt;

  Device({
    required this.id,
    required this.location,
    required this.type,
    required this.deviceToken,
    required this.controls,
    required this.sensors,
    required this.createdAt,
    required this.updatedAt,
  });
}
