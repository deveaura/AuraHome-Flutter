import 'package:fpdart/fpdart.dart';

import '../../../../core/error/failure.dart';

abstract class DeviceRepository {
  TaskEither<Failure, void> updateDeviceLocation(
    int deviceId,
    String newLocation,
  );
}
