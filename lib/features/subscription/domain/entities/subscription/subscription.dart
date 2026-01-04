import 'package:freezed_annotation/freezed_annotation.dart';
import '../subscription_plan/subscription_plan.dart';

part 'subscription.freezed.dart';

@freezed
abstract class Subscription with _$Subscription {
  const factory Subscription({
    required int id,
    required SubscriptionPlan plan,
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
  }) = _Subscription;
}
