part of 'subscription_cubit.dart';

@freezed
abstract class SubscriptionState with _$SubscriptionState {
  const factory SubscriptionState.initial() = _Initial;
  const factory SubscriptionState.loading() = _Loading;
  const factory SubscriptionState.loaded({
    required List<SubscriptionPlan> plans,
    required List<Subscription> history,
    required Subscription? currentSubscription,
    required DeviceLimit deviceLimit,
  }) = _Loaded;
  const factory SubscriptionState.error(String message) = _Error;
}
