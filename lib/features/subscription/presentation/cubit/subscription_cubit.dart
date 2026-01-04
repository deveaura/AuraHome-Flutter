import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/device_limit/device_limit.dart';
import '../../domain/entities/subscription/subscription.dart';
import '../../domain/entities/subscription_plan/subscription_plan.dart';
import '../../domain/usecases/cancel_subscription.dart';
import '../../domain/usecases/check_device_limit.dart';
import '../../domain/usecases/get_available_plans.dart';
import '../../domain/usecases/get_current_subscription.dart';
import '../../domain/usecases/get_subscription_history.dart';

part 'subscription_cubit.freezed.dart';
part 'subscription_state.dart';

class SubscriptionCubit extends Cubit<SubscriptionState> {
  final GetAvailablePlans _getAvailablePlans;
  final GetCurrentSubscription _getCurrentSubscription;
  final GetSubscriptionHistory _getSubscriptionHistory;
  final CancelSubscription _cancelSubscription;
  final CheckDeviceLimit _checkDeviceLimit;

  SubscriptionCubit({
    required GetCurrentSubscription getCurrentSubscription,
    required GetAvailablePlans getAvailablePlans,
    required GetSubscriptionHistory getSubscriptionHistory,
    required CancelSubscription cancelSubscription,
    required CheckDeviceLimit checkDeviceLimit,
  }) : _cancelSubscription = cancelSubscription,
       _getSubscriptionHistory = getSubscriptionHistory,
       _getCurrentSubscription = getCurrentSubscription,
       _getAvailablePlans = getAvailablePlans,
       _checkDeviceLimit = checkDeviceLimit,
       super(const SubscriptionState.initial());

  void initialize(bool hasActiveSubscription) {
    state.maybeWhen(
      initial: () =>
          loadSubscriptionData(hasActiveSubscription: hasActiveSubscription),
      orElse: () {},
    );
  }

  Future<void> loadSubscriptionData({
    required bool hasActiveSubscription,
  }) async {
    emit(const SubscriptionState.loading());

    final plansResult = await _getAvailablePlans().run();
    final historyResult = await _getSubscriptionHistory().run();
    final deviceLimitResult = await _checkDeviceLimit().run();

    if (isClosed) return;

    plansResult.match(
      (failure) => emit(SubscriptionState.error(failure.toString())),
      (plans) {
        historyResult.match(
          (failure) => emit(SubscriptionState.error(failure.toString())),
          (history) {
            deviceLimitResult.match(
              (failure) => emit(SubscriptionState.error(failure.toString())),
              (deviceLimit) async {
                final currentSubscriptionResult = (hasActiveSubscription)
                    ? await _getCurrentSubscription().run()
                    : null;

                if (isClosed) return;

                final currentSubscription = currentSubscriptionResult
                    ?.getRight()
                    .toNullable();

                emit(
                  SubscriptionState.loaded(
                    plans: plans,
                    history: history,
                    deviceLimit: deviceLimit,
                    currentSubscription: currentSubscription,
                  ),
                );
              },
            );
          },
        );
      },
    );
  }

  Future<void> cancelActiveSubscription(String password) async {
    // This might need a separate state or a way to show success/failure without resetting the whole page state
    // For now, we'll just reload data on success
    final result = await _cancelSubscription(password).run();

    if (isClosed) return;

    result.match(
      (failure) => emit(SubscriptionState.error(failure.toString())),
      (_) => loadSubscriptionData(hasActiveSubscription: false),
    );
  }
}
