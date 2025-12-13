import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../../shared/domain/values/device_type.dart';
import '../../../domain/entities/device.dart';
import '../device_control_model/device_control_model.dart';
import '../device_sensor_model/device_sensor_model.dart';

part 'device_model.freezed.dart';
part 'device_model.g.dart';

@freezed
abstract class DeviceModel with _$DeviceModel {
  @JsonSerializable(explicitToJson: true)
  const factory DeviceModel({
    required int id,
    required String location,
    required String type,
    required String deviceToken,
    required List<DeviceControlModel> controls,
    required List<DeviceSensorModel> sensors,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _DeviceModel;

  const DeviceModel._();

  factory DeviceModel.fromJson(Map<String, dynamic> json) =>
      _$DeviceModelFromJson(json);

  Device toEntity() {
    return Device(
      id: id,
      location: location,
      type: DeviceType.fromString(type) ?? DeviceType.dlp,
      deviceToken: deviceToken,
      controls: controls.map((control) => control.toEntity()).toList(),
      sensors: sensors.map((sensor) => sensor.toEntity()).toList(),
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
