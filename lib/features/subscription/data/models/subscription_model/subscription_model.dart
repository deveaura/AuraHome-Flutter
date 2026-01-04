import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../domain/entities/subscription/subscription.dart';
import '../subscription_plan_model/subscription_plan_model.dart';

part 'subscription_model.freezed.dart';
part 'subscription_model.g.dart';

@freezed
abstract class SubscriptionModel with _$SubscriptionModel {
  const SubscriptionModel._();

  const factory SubscriptionModel({
    required int id,
    required SubscriptionPlanModel plan,
    required String planName,
    required DateTime startsAt,
    required DateTime endsAt,
    required String status,
    required double pricePaid,
    required String pricePaidFormatted,
    required String paymentMethod,
    String? transactionNumber,
    String? notes,
    required bool isActive,
    required bool isExpired,
    required int daysRemaining,
    required DateTime createdAt,
  }) = _SubscriptionModel;

  factory SubscriptionModel.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionModelFromJson(json);

  Subscription toEntity() => Subscription(
    id: id,
    plan: plan.toEntity(),
    planName: planName,
    startsAt: startsAt,
    endsAt: endsAt,
    status: status,
    pricePaid: pricePaid,
    pricePaidFormatted: pricePaidFormatted,
    paymentMethod: paymentMethod,
    transactionNumber: transactionNumber,
    notes: notes,
    isActive: isActive,
    isExpired: isExpired,
    daysRemaining: daysRemaining,
    createdAt: createdAt,
  );
}
