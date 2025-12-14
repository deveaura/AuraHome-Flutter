import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/utilities/logger.dart';
import '../../domain/repositories/device_repository.dart';
import '../datasources/device_remote_datasource.dart';

class DeviceRepositoryImpl implements DeviceRepository {
  final DeviceRemoteDataSource _remoteDataSource;

  DeviceRepositoryImpl(this._remoteDataSource);

  @override
  TaskEither<Failure, void> updateDeviceLocation(
    int deviceId,
    String newLocation,
  ) {
    return TaskEither.tryCatch(
      () async {
        await _remoteDataSource.updateDeviceLocation(deviceId, newLocation);
      },
      (error, stackTrace) {
        if (error is! DioException) {
          logger.severe(
            '[Update Device Location] Failed to update device location',
            error,
            stackTrace,
          );
        }
        return Failure.handleError(error);
      },
    );
  }
}
