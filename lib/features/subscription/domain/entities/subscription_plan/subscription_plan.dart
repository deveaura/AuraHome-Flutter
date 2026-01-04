import 'package:freezed_annotation/freezed_annotation.dart';

part 'subscription_plan.freezed.dart';

@freezed
abstract class SubscriptionPlan with _$SubscriptionPlan {
  const factory SubscriptionPlan({
    required int id,
    required String name,
    required String description,
    required double price,
    required String priceFormatted,
    required int periodDays,
    required int maxDevices,
    required bool isActive,
    required DateTime createdAt,
  }) = _SubscriptionPlan;
}
