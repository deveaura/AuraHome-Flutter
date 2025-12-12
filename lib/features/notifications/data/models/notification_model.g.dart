// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_NotificationModel _$NotificationModelFromJson(Map<String, dynamic> json) =>
    _NotificationModel(
      title: json['title'] as String,
      body: json['body'] as String,
      data: DataModel.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$NotificationModelToJson(_NotificationModel instance) =>
    <String, dynamic>{
      'title': instance.title,
      'body': instance.body,
      'data': instance.data.toJson(),
    };

_DataModel _$DataModelFromJson(Map<String, dynamic> json) => _DataModel(
  deviceToken: json['device_token'] as String,
  deviceType: json['device_type'] as String,
  alertType: json['alert_type'] as String,
  value: json['value'] as String,
  threshold: json['threshold'] as String?,
);

Map<String, dynamic> _$DataModelToJson(_DataModel instance) =>
    <String, dynamic>{
      'device_token': instance.deviceToken,
      'device_type': instance.deviceType,
      'alert_type': instance.alertType,
      'value': instance.value,
      'threshold': instance.threshold,
    };
