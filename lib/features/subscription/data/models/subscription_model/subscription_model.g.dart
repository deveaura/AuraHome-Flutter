// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subscription_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SubscriptionModel _$SubscriptionModelFromJson(Map<String, dynamic> json) =>
    _SubscriptionModel(
      id: (json['id'] as num).toInt(),
      plan: SubscriptionPlanModel.fromJson(
        json['plan'] as Map<String, dynamic>,
      ),
      planName: json['plan_name'] as String,
      startsAt: DateTime.parse(json['starts_at'] as String),
      endsAt: DateTime.parse(json['ends_at'] as String),
      status: json['status'] as String,
      pricePaid: (json['price_paid'] as num).toDouble(),
      pricePaidFormatted: json['price_paid_formatted'] as String,
      paymentMethod: json['payment_method'] as String,
      transactionNumber: json['transaction_number'] as String?,
      notes: json['notes'] as String?,
      isActive: json['is_active'] as bool,
      isExpired: json['is_expired'] as bool,
      daysRemaining: (json['days_remaining'] as num).toInt(),
      createdAt: DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$SubscriptionModelToJson(_SubscriptionModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'plan': instance.plan,
      'plan_name': instance.planName,
      'starts_at': instance.startsAt.toIso8601String(),
      'ends_at': instance.endsAt.toIso8601String(),
      'status': instance.status,
      'price_paid': instance.pricePaid,
      'price_paid_formatted': instance.pricePaidFormatted,
      'payment_method': instance.paymentMethod,
      'transaction_number': instance.transactionNumber,
      'notes': instance.notes,
      'is_active': instance.isActive,
      'is_expired': instance.isExpired,
      'days_remaining': instance.daysRemaining,
      'created_at': instance.createdAt.toIso8601String(),
    };
