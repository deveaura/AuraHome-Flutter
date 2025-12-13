import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/utilities/logger.dart';
import '../../domain/entities/device.dart';
import '../../domain/repositories/devices_repository.dart';
import '../datasources/devices_remote_datasource.dart';

class DevicesRepositoryImpl implements DevicesRepository {
  final DevicesRemoteDataSource _devicesRemote;

  const DevicesRepositoryImpl({required DevicesRemoteDataSource devicesRemote})
    : _devicesRemote = devicesRemote;

  @override
  TaskEither<Failure, List<Device>> getDevices() {
    return TaskEither.tryCatch(
      () async {
        final models = await _devicesRemote.getDevices();
        return models.map((m) => m.toEntity()).toList();
      },
      (error, stackTrace) {
        if (error is! DioException) {
          logger.severe(
            '[Get Devices] Failed to fetch devices',
            error,
            stackTrace,
          );
        }
        return Failure.handleError(error);
      },
    );
  }
}
