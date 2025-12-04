part of 'change_password_cubit.dart';

@freezed
abstract class ChangePasswordState with _$ChangePasswordState {
  const factory ChangePasswordState.initial() = _Initial;

  const factory ChangePasswordState.loading() = _Loading;

  const factory ChangePasswordState.success() = _Success;

  const factory ChangePasswordState.error(String message) = _Error;
}
