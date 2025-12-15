// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sensor_reading_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SensorReadingModel _$SensorReadingModelFromJson(Map<String, dynamic> json) =>
    _SensorReadingModel(
      sensorId: json['sensor_id'] as String,
      type: json['type'] as String,
      value: (json['value'] as num).toDouble(),
      unit: json['unit'] as String,
      timestamp: DateTime.parse(json['timestamp'] as String),
    );

Map<String, dynamic> _$SensorReadingModelToJson(_SensorReadingModel instance) =>
    <String, dynamic>{
      'sensor_id': instance.sensorId,
      'type': instance.type,
      'value': instance.value,
      'unit': instance.unit,
      'timestamp': instance.timestamp.toIso8601String(),
    };
