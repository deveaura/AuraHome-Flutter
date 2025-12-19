import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/utilities/logger.dart';
import '../../domain/entities/device_control_command.dart';
import '../../domain/entities/sensor_reading.dart';
import '../../domain/repositories/device_repository.dart';
import '../datasources/device_mqtt_datasource.dart';
import '../datasources/device_remote_datasource.dart';

class DeviceRepositoryImpl implements DeviceRepository {
  final DeviceRemoteDataSource _remoteDataSource;
  final DeviceMqttDataSource _mqttDataSource;

  DeviceRepositoryImpl(this._remoteDataSource, this._mqttDataSource);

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

  @override
  TaskEither<Failure, bool> connectToMqtt(
    String clientId,
    String username,
    String password,
  ) {
    return TaskEither.tryCatch(
      () async {
        return await _mqttDataSource.connect(clientId, username, password);
      },
      (error, stackTrace) {
        logger.severe('[MQTT] Failed to connect to MQTT', error, stackTrace);
        return Failure.handleError(error);
      },
    );
  }

  @override
  TaskEither<Failure, void> disconnectFromMqtt() {
    return TaskEither.tryCatch(
      () async {
        _mqttDataSource.disconnect();
      },
      (error, stackTrace) {
        logger.severe(
          '[MQTT] Failed to disconnect from MQTT',
          error,
          stackTrace,
        );
        return Failure.handleError(error);
      },
    );
  }

  @override
  TaskEither<Failure, Stream<SensorReading>> subscribeToSensor(
    String mqttTopic,
    String sensorId,
    String sensorType,
    String unit,
  ) {
    return TaskEither.tryCatch(
      () async {
        return _mqttDataSource.subscribeToSensor(
          mqttTopic: mqttTopic,
          sensorId: sensorId,
          sensorType: sensorType,
          unit: unit,
        );
      },
      (error, stackTrace) {
        logger.severe(
          '[MQTT] Failed to subscribe to sensor',
          error,
          stackTrace,
        );
        return Failure.handleError(error);
      },
    );
  }

  @override
  TaskEither<Failure, void> publishControlCommand(
    String mqttTopic,
    DeviceControlCommand command,
  ) {
    return TaskEither.tryCatch(
      () async {
        _mqttDataSource.publishControlCommand(
          mqttTopic: mqttTopic,
          command: command,
        );
      },
      (error, stackTrace) {
        logger.severe(
          '[MQTT] Failed to publish control command',
          error,
          stackTrace,
        );
        return Failure.handleError(error);
      },
    );
  }

  @override
  TaskEither<Failure, void> unsubscribeFromTopic(String mqttTopic) {
    return TaskEither.tryCatch(
      () async {
        _mqttDataSource.unsubscribeFromTopic(mqttTopic);
      },
      (error, stackTrace) {
        logger.severe(
          '[MQTT] Failed to unsubscribe from topic',
          error,
          stackTrace,
        );
        return Failure.handleError(error);
      },
    );
  }

  @override
  Stream<bool> getMqttConnectionStatus() {
    return _mqttDataSource.getConnectionStatus();
  }
}
