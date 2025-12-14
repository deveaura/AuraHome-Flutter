import 'package:fpdart/fpdart.dart';

import '../../../../core/error/failure.dart';
import '../repositories/device_repository.dart';

class UpdateDeviceLocation {
  final DeviceRepository _repository;

  UpdateDeviceLocation(this._repository);

  TaskEither<Failure, void> call(int deviceId, String newLocation) {
    return _repository.updateDeviceLocation(deviceId, newLocation);
  }
}
