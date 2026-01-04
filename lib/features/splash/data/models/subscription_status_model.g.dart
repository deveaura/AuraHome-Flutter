// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subscription_status_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SubscriptionStatusModel _$SubscriptionStatusModelFromJson(
  Map<String, dynamic> json,
) => _SubscriptionStatusModel(
  hasSubscription: json['has_subscription'] as bool,
  status: json['status'] as String,
);

Map<String, dynamic> _$SubscriptionStatusModelToJson(
  _SubscriptionStatusModel instance,
) => <String, dynamic>{
  'has_subscription': instance.hasSubscription,
  'status': instance.status,
};
