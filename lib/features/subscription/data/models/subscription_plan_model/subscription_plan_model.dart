import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../domain/entities/subscription_plan/subscription_plan.dart';

part 'subscription_plan_model.freezed.dart';
part 'subscription_plan_model.g.dart';

@freezed
abstract class SubscriptionPlanModel with _$SubscriptionPlanModel {
  const SubscriptionPlanModel._();

  const factory SubscriptionPlanModel({
    required int id,
    required String name,
    required String description,
    required double price,
    required String priceFormatted,
    required int periodDays,
    required int maxDevices,
    required bool isActive,
    required DateTime createdAt,
  }) = _SubscriptionPlanModel;

  factory SubscriptionPlanModel.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionPlanModelFromJson(json);

  SubscriptionPlan toEntity() => SubscriptionPlan(
    id: id,
    name: name,
    description: description,
    price: price,
    priceFormatted: priceFormatted,
    periodDays: periodDays,
    maxDevices: maxDevices,
    isActive: isActive,
    createdAt: createdAt,
  );
}
