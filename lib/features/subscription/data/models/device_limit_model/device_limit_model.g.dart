// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'device_limit_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DeviceLimitModel _$DeviceLimitModelFromJson(Map<String, dynamic> json) =>
    _DeviceLimitModel(
      canAddDevice: json['can_add_device'] as bool,
      remainingSlots: (json['remaining_slots'] as num).toInt(),
    );

Map<String, dynamic> _$DeviceLimitModelToJson(_DeviceLimitModel instance) =>
    <String, dynamic>{
      'can_add_device': instance.canAddDevice,
      'remaining_slots': instance.remainingSlots,
    };
