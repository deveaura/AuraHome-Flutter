import 'package:fpdart/fpdart.dart';

import '../../../../core/error/failure.dart';
import '../entities/device.dart';

abstract class DevicesRepository {
  /// Get all devices for the current user
  TaskEither<Failure, List<Device>> getDevices();
}
