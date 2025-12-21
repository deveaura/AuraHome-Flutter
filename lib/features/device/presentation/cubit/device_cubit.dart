import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/utilities/logger.dart';
import '../../domain/entities/device_control_command.dart';
import '../../domain/entities/sensor_reading.dart';
import '../../domain/usecases/connect_to_mqtt.dart';
import '../../domain/usecases/disconnect_from_mqtt.dart';
import '../../domain/usecases/publish_control_command.dart';
import '../../domain/usecases/subscribe_to_sensor.dart';
import '../../domain/usecases/update_device_location.dart';

part 'device_state.dart';
part 'device_cubit.freezed.dart';

class DeviceCubit extends Cubit<DeviceState> {
  final UpdateDeviceLocation _updateDeviceLocation;
  final ConnectToMqtt _connectToMqtt;
  final DisconnectFromMqtt _disconnectFromMqtt;
  final SubscribeToSensor _subscribeToSensor;
  final PublishControlCommand _publishControlCommand;

  final Map<String, StreamSubscription<SensorReading>> _sensorSubscriptions =
      {};
  final Map<String, SensorReading> _latestReadings = {};

  DeviceCubit({
    required UpdateDeviceLocation updateDeviceLocation,
    required ConnectToMqtt connectToMqtt,
    required DisconnectFromMqtt disconnectFromMqtt,
    required SubscribeToSensor subscribeToSensor,
    required PublishControlCommand publishControlCommand,
  }) : _updateDeviceLocation = updateDeviceLocation,
       _connectToMqtt = connectToMqtt,
       _disconnectFromMqtt = disconnectFromMqtt,
       _subscribeToSensor = subscribeToSensor,
       _publishControlCommand = publishControlCommand,
       super(const DeviceState.initial());

  Map<String, SensorReading> get latestReadings => _latestReadings;

  Future<void> modifyDeviceLocation(int deviceId, String newLocation) async {
    emit(const DeviceState.updatingLocation());
    final result = await _updateDeviceLocation(deviceId, newLocation).run();

    if (isClosed) return;

    result.fold(
      (failure) => emit(DeviceState.errorUpdatingLocation(failure.toString())),
      (_) => emit(const DeviceState.updatedLocation()),
    );
  }

  /// Connect to MQTT broker
  Future<void> connectMqtt(
    String clientId,
    String username,
    String password,
  ) async {
    logger.info('[DeviceCubit] Connecting to MQTT...');
    emit(const DeviceState.mqttConnecting());
    final result = await _connectToMqtt(clientId, username, password).run();

    if (isClosed) return;

    result.fold(
      (failure) {
        logger.severe('[DeviceCubit] MQTT connection failed: $failure');
        emit(DeviceState.mqttError(failure.toString()));
      },
      (connected) {
        if (connected) {
          logger.info('[DeviceCubit] MQTT connected successfully');
          emit(const DeviceState.mqttConnected());
        } else {
          logger.warning('[DeviceCubit] MQTT connection returned false');
          emit(const DeviceState.mqttError('Failed to connect to MQTT'));
        }
      },
    );
  }

  /// Disconnect from MQTT broker
  Future<void> disconnectMqtt() async {
    // Cancel all sensor subscriptions
    for (final subscription in _sensorSubscriptions.values) {
      await subscription.cancel();
    }
    _sensorSubscriptions.clear();
    _latestReadings.clear();

    final result = await _disconnectFromMqtt().run();

    if (isClosed) return;

    result.fold(
      (failure) => emit(DeviceState.mqttError(failure.toString())),
      (_) => emit(const DeviceState.mqttDisconnected()),
    );
  }

  /// Subscribe to a sensor and listen for readings
  Future<void> subscribeToSensorTopic({
    required String mqttTopic,
    required String sensorId,
    required String sensorType,
    required String unit,
  }) async {
    logger.info(
      '[DeviceCubit] Subscribing to sensor: $sensorId, topic: $mqttTopic',
    );
    final result = await _subscribeToSensor(
      mqttTopic: mqttTopic,
      sensorId: sensorId,
      sensorType: sensorType,
      unit: unit,
    ).run();

    if (isClosed) return;

    result.fold(
      (failure) {
        logger.severe(
          '[DeviceCubit] Subscription failed for $sensorId: $failure',
        );
        emit(DeviceState.mqttError(failure.toString()));
      },
      (stream) {
        logger.info('[DeviceCubit] Successfully subscribed to $sensorId');
        // Cancel existing subscription if any
        _sensorSubscriptions[sensorId]?.cancel();

        // Subscribe to the sensor reading stream
        _sensorSubscriptions[sensorId] = stream.listen(
          (reading) {
            logger.fine(
              '[DeviceCubit] Received reading for $sensorId: ${reading.value}',
            );
            _latestReadings[sensorId] = reading;
            if (!isClosed) {
              emit(
                DeviceState.sensorReadingReceived(
                  sensorId: sensorId,
                  reading: reading,
                ),
              );
            }
          },
          onError: (error) {
            logger.warning('[DeviceCubit] Sensor error for $sensorId: $error');
            if (!isClosed) {
              emit(DeviceState.mqttError('Sensor error: $error'));
            }
          },
        );
      },
    );
  }

  /// Publish a control command to a device
  Future<void> sendControlCommand({
    required String mqttTopic,
    required String controlId,
    required String controlType,
    required dynamic command,
  }) async {
    final controlCommand = DeviceControlCommand(
      controlId: controlId,
      type: controlType,
      command: command,
    );

    final result = await _publishControlCommand(
      mqttTopic: mqttTopic,
      command: controlCommand,
    ).run();

    if (isClosed) return;

    result.fold(
      (failure) => emit(DeviceState.controlCommandError(failure.toString())),
      (_) => emit(const DeviceState.controlCommandSent()),
    );
  }

  /// Get the latest reading for a specific sensor
  SensorReading? getLatestReading(String sensorId) {
    return _latestReadings[sensorId];
  }

  @override
  Future<void> close() async {
    // Cancel all subscriptions
    for (final subscription in _sensorSubscriptions.values) {
      await subscription.cancel();
    }
    _sensorSubscriptions.clear();
    _latestReadings.clear();
    return super.close();
  }
}
