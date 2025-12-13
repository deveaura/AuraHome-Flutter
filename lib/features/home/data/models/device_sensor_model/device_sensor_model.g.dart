// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'device_sensor_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DeviceSensorModel _$DeviceSensorModelFromJson(Map<String, dynamic> json) =>
    _DeviceSensorModel(
      id: (json['id'] as num).toInt(),
      sensorId: json['sensor_id'] as String,
      type: json['type'] as String,
      unit: json['unit'] as String,
      mqttTopic: json['mqtt_topic'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$DeviceSensorModelToJson(_DeviceSensorModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'sensor_id': instance.sensorId,
      'type': instance.type,
      'unit': instance.unit,
      'mqtt_topic': instance.mqttTopic,
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
    };
