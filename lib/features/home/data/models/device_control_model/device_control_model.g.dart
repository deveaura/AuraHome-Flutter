// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'device_control_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DeviceControlModel _$DeviceControlModelFromJson(Map<String, dynamic> json) =>
    _DeviceControlModel(
      id: (json['id'] as num).toInt(),
      controlId: json['control_id'] as String,
      type: json['type'] as String,
      mqttTopic: json['mqtt_topic'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$DeviceControlModelToJson(_DeviceControlModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'control_id': instance.controlId,
      'type': instance.type,
      'mqtt_topic': instance.mqttTopic,
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
    };
