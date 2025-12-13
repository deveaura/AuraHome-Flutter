import 'package:fpdart/fpdart.dart';

import '../../../../core/error/failure.dart';
import '../entities/device.dart';
import '../repositories/devices_repository.dart';

class GetDevices {
  final DevicesRepository _repository;

  GetDevices(this._repository);

  TaskEither<Failure, List<Device>> call() {
    return _repository.getDevices();
  }
}
