part of 'injection_container.dart';

/// Initializes device feature dependencies.
Future<void> initDeviceDependencies() async {
  // MQTT Service
  _registerLazySingletonIfAbsent<MqttService>(
    () => MqttService(
      clientId: 'aurahome_${DateTime.now().millisecondsSinceEpoch}',
    ),
  );

  // Data Sources
  _registerLazySingletonIfAbsent<DeviceRemoteDataSource>(
    () => DeviceRemoteDataSourceImpl(),
  );

  _registerLazySingletonIfAbsent<DeviceMqttDataSource>(
    () => DeviceMqttDataSourceImpl(getIt()),
  );

  // Repositories
  _registerLazySingletonIfAbsent<DeviceRepository>(
    () => DeviceRepositoryImpl(getIt(), getIt()),
  );

  // Use Cases
  _registerFactoryIfAbsent<UpdateDeviceLocation>(
    () => UpdateDeviceLocation(getIt()),
  );

  _registerFactoryIfAbsent<ConnectToMqtt>(() => ConnectToMqtt(getIt()));

  _registerFactoryIfAbsent<DisconnectFromMqtt>(
    () => DisconnectFromMqtt(getIt()),
  );

  _registerFactoryIfAbsent<SubscribeToSensor>(() => SubscribeToSensor(getIt()));

  _registerFactoryIfAbsent<PublishControlCommand>(
    () => PublishControlCommand(getIt()),
  );

  // Cubits
  _registerFactoryIfAbsent<DeviceCubit>(
    () => DeviceCubit(
      updateDeviceLocation: getIt(),
      connectToMqtt: getIt(),
      disconnectFromMqtt: getIt(),
      subscribeToSensor: getIt(),
      publishControlCommand: getIt(),
    ),
  );
}
