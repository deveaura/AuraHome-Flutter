import '../../../../shared/domain/values/device_type.dart';
import '../../domain/entities/device.dart';

List<Device> getMockDevices() {
  return [
    Device(
      id: 1,
      location: 'Living Room',
      type: DeviceType.dlp,
      deviceToken: 'token1',
      controls: [],
      sensors: [],
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    ),
    Device(
      id: 2,
      location: 'Bedroom',
      type: DeviceType.dgp,
      deviceToken: 'token2',
      controls: [],
      sensors: [],
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    ),
    Device(
      id: 3,
      location: 'Kitchen',
      type: DeviceType.tep,
      deviceToken: 'token3',
      controls: [],
      sensors: [],
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    ),
    Device(
      id: 4,
      location: 'Bathroom',
      type: DeviceType.gtp,
      deviceToken: 'token4',
      controls: [],
      sensors: [],
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    ),
  ];
}
