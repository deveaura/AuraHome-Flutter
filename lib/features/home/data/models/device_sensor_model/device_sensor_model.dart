import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../domain/entities/device_sensor.dart';

part 'device_sensor_model.freezed.dart';
part 'device_sensor_model.g.dart';

@freezed
abstract class DeviceSensorModel with _$DeviceSensorModel {
  const factory DeviceSensorModel({
    required int id,
    required String sensorId,
    required String type,
    required String unit,
    required String mqttTopic,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _DeviceSensorModel;

  const DeviceSensorModel._();

  factory DeviceSensorModel.fromJson(Map<String, dynamic> json) =>
      _$DeviceSensorModelFromJson(json);

  DeviceSensor toEntity() {
    return DeviceSensor(
      id: id,
      sensorId: sensorId,
      type: type,
      unit: unit,
      mqttTopic: mqttTopic,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
