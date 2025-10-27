part of 'auth_cubit.dart';

@freezed
class AuthState with _$AuthState {
  const factory AuthState.initial() = _Initial;
  const factory AuthState.authLoading() = _AuthLoading;
  const factory AuthState.authenticated({required AuthTokens tokens}) =
      _Authenticated;
  const factory AuthState.authError(String message) = _AuthError;
}
