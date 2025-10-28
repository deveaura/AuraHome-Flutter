import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/error/failure.dart';
import '../../domain/entities/auth_tokens.dart';
import '../../domain/usecases/login_user.dart';

part 'auth_state.dart';
part 'auth_cubit.freezed.dart';

class AuthCubit extends Cubit<AuthState> {
  final LoginUser _loginUser;

  AuthCubit({required LoginUser loginUser})
    : _loginUser = loginUser,
      super(AuthState.initial());

  Future<void> login({
    required String mobileNumber,
    required String password,
  }) async {
    emit(AuthState.authLoading());

    final result = await _loginUser(
      mobileNumber: mobileNumber,
      password: password,
    ).run();

    if (isClosed) return;

    result.fold(
      (failure) {
        final String message;
        if (failure is UnauthorizedError) {
          message = AppStrings.invalidAuthCredentials;
        } else {
          message = failure.toString();
        }
        emit(AuthState.authError(message));
      },
      (tokens) {
        emit(AuthState.authenticated(tokens: tokens));
      },
    );
  }
}
