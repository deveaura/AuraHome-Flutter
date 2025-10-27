import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/error/failure.dart';
import '../../domain/entities/auth_tokens.dart';
import '../../domain/entities/registration_data.dart';
import '../../domain/usecases/login_user.dart';
import '../../domain/usecases/register_user.dart';

part 'auth_state.dart';
part 'auth_cubit.freezed.dart';

class AuthCubit extends Cubit<AuthState> {
  final LoginUser _loginUser;
  final RegisterUser _registerUser;

  AuthCubit({required LoginUser loginUser, required RegisterUser registerUser})
    : _loginUser = loginUser,
      _registerUser = registerUser,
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

  Future<void> register({
    required String fullName,
    required String email,
    required String schoolName,
    required String gender,
    required String mobileNumber,
    required String password,
    required String description,
  }) async {
    emit(AuthState.authLoading());

    final result = await _registerUser(
      data: RegistrationData(
        fullName: fullName,
        email: email,
        schoolName: schoolName,
        gender: gender,
        mobileNumber: mobileNumber,
        password: password,
        description: description,
      ),
    ).run();

    if (isClosed) return;

    result.fold(
      (failure) => emit(AuthState.authError(failure.toString())),
      (tokens) => emit(AuthState.authenticated(tokens: tokens)),
    );
  }
}
