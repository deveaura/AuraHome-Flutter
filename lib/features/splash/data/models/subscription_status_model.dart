import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/subscription_status.dart';

part 'subscription_status_model.freezed.dart';
part 'subscription_status_model.g.dart';

@freezed
abstract class SubscriptionStatusModel with _$SubscriptionStatusModel {
  const SubscriptionStatusModel._();

  const factory SubscriptionStatusModel({
    required bool hasSubscription,
    required String status,
  }) = _SubscriptionStatusModel;

  factory SubscriptionStatusModel.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionStatusModelFromJson(json);

  SubscriptionStatus toEntity() =>
      SubscriptionStatus(hasSubscription: hasSubscription, status: status);
}
