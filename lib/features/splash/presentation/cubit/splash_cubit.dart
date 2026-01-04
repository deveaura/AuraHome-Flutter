import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/usecases/check_server_health.dart';
import '../../domain/usecases/get_subscription_status.dart';

part 'splash_state.dart';
part 'splash_cubit.freezed.dart';

class SplashCubit extends Cubit<SplashState> {
  final CheckServerHealth _checkServerHealth;
  final GetSubscriptionStatus _getSubscriptionStatus;

  SplashCubit({
    required CheckServerHealth checkServerHealth,
    required GetSubscriptionStatus getSubscriptionStatus,
  }) : _getSubscriptionStatus = getSubscriptionStatus,
       _checkServerHealth = checkServerHealth,
       super(const SplashState.initial());

  Future<void> checkServerHealth() async {
    emit(const SplashState.checkingServerHealth());
    final result = await _checkServerHealth().run();

    if (isClosed) return;

    result.match(
      (failure) => emit(SplashState.error(failure.toString())),
      (_) => emit(const SplashState.checkedServerHealth()),
    );
  }

  Future<void> checkSubscriptionStatus() async {
    emit(const SplashState.checkingSubscription());
    final result = await _getSubscriptionStatus().run();

    if (isClosed) return;

    result.match(
      (failure) => emit(SplashState.error(failure.toString())),
      (status) => emit(SplashState.checkedSubscription(status.hasSubscription)),
    );
  }
}
