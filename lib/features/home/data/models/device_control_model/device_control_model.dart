import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../domain/entities/device_control.dart';

part 'device_control_model.freezed.dart';
part 'device_control_model.g.dart';

@freezed
abstract class DeviceControlModel with _$DeviceControlModel {
  const factory DeviceControlModel({
    required int id,
    required String controlId,
    required String type,
    required String mqttTopic,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _DeviceControlModel;

  const DeviceControlModel._();

  factory DeviceControlModel.fromJson(Map<String, dynamic> json) =>
      _$DeviceControlModelFromJson(json);

  DeviceControl toEntity() {
    return DeviceControl(
      id: id,
      controlId: controlId,
      type: type,
      mqttTopic: mqttTopic,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
