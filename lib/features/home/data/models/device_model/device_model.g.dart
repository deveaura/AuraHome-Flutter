// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'device_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DeviceModel _$DeviceModelFromJson(Map<String, dynamic> json) => _DeviceModel(
  id: (json['id'] as num).toInt(),
  location: json['location'] as String,
  type: json['type'] as String,
  deviceToken: json['device_token'] as String,
  controls: (json['controls'] as List<dynamic>)
      .map((e) => DeviceControlModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  sensors: (json['sensors'] as List<dynamic>)
      .map((e) => DeviceSensorModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  createdAt: DateTime.parse(json['created_at'] as String),
  updatedAt: DateTime.parse(json['updated_at'] as String),
);

Map<String, dynamic> _$DeviceModelToJson(_DeviceModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'location': instance.location,
      'type': instance.type,
      'device_token': instance.deviceToken,
      'controls': instance.controls.map((e) => e.toJson()).toList(),
      'sensors': instance.sensors.map((e) => e.toJson()).toList(),
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
    };
