part of 'splash_cubit.dart';

@freezed
abstract class SplashState with _$SplashState {
  const factory SplashState.initial() = _Initial;

  const factory SplashState.checkingServerHealth() = _CheckingServerHealth;
  const factory SplashState.checkedServerHealth() = _CheckedServerHealth;

  const factory SplashState.checkingSubscription() = _CheckingSubscription;
  const factory SplashState.checkedSubscription(bool hasSubscription) =
      _CheckedSubscription;

  const factory SplashState.error(String message) = _Error;
}
