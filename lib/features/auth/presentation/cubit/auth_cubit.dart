import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/constants/app_preferences.dart';
import '../../../../core/dependencies/injection_container.dart';
import '../../../../core/error/failure.dart';
import '../../domain/entities/auth_tokens/auth_tokens.dart';
import '../../domain/entities/login_result/login_result.dart';
import '../../domain/entities/user/user.dart';
import '../../domain/usecases/login_user.dart';
import '../../domain/usecases/send_email_otp.dart';
import '../../domain/usecases/verify_email.dart';
import '../../domain/usecases/verify_otp.dart';

part 'auth_state.dart';
part 'auth_cubit.freezed.dart';

class AuthCubit extends Cubit<AuthState> {
  final LoginUser _loginUser;
  final SendEmailOtp _sendEmailOtp;
  final VerifyOtp _verifyOtp;
  final VerifyEmail _verifyEmail;

  Timer? _coolDownTimer;
  int _currentCoolDownDuration = 60; // Start with 1 minutes (60 seconds)
  int _remainingCoolDownSeconds = 0;

  int get remainingCoolDownSeconds => _remainingCoolDownSeconds;
  bool get canResendOtp => _remainingCoolDownSeconds <= 0;

  AuthCubit({
    required LoginUser loginUser,
    required SendEmailOtp sendEmailOtp,
    required VerifyOtp verifyOtp,
    required VerifyEmail verifyEmail,
  }) : _loginUser = loginUser,
       _sendEmailOtp = sendEmailOtp,
       _verifyOtp = verifyOtp,
       _verifyEmail = verifyEmail,
       super(AuthState.initial());

  @override
  Future<void> close() {
    _coolDownTimer?.cancel();
    return super.close();
  }

  Future<void> login({required String email, required String password}) async {
    emit(AuthState.authLoading());

    final result = await _loginUser(email: email, password: password).run();

    if (isClosed) return;

    result.fold(
      (failure) {
        final String message;
        if (failure is UnprocessableContent) {
          // Use the formatted errors getter for clean error display
          message = failure.formattedErrors;
        } else {
          message = failure.toString();
        }
        emit(AuthState.authError(message));
      },
      (loginResult) {
        // Handle different login results using pattern matching
        loginResult.when(
          authenticated: (user, tokens) async {
            // User logged in successfully with tokens
            await getIt<SharedPreferencesWithCache>().setBool(
              AppPreferences.shouldRedirectToHome,
              true,
            );
            emit(AuthState.authenticated(user: user, tokens: tokens));
          },
          twoFactorRequired: (userId, twoFactorMethod, message) {
            // User needs to verify 2FA
            final verificationType = twoFactorMethod == 'app'
                ? OtpVerificationType.authenticator2FA
                : OtpVerificationType.email2FA;
            emit(
              AuthState.otpRequired(
                userId: userId,
                email: email,
                verificationType: verificationType,
              ),
            );
          },
          emailVerificationRequired: (userId, message) {
            // User needs to verify email
            emit(
              AuthState.otpRequired(
                userId: userId,
                email: email,
                verificationType: OtpVerificationType.emailVerification,
              ),
            );
          },
        );
      },
    );
  }

  Future<void> sendEmailOtp({
    required OtpVerificationType type,
    required String email,
  }) async {
    emit(AuthState.sendingOtpEmail());
    final result = await _sendEmailOtp(email).run();

    if (isClosed) return;

    result.fold(
      (failure) {
        emit(AuthState.authError(failure.toString()));
      },
      (userId) {
        // Start coolDown after successful email send
        _startCoolDown();
        emit(
          AuthState.otpEmailSent(
            verificationType: type,
            userId: userId,
            email: email,
            coolDownSeconds: _currentCoolDownDuration,
          ),
        );
        // Increment coolDown for next time (5 more minutes)
        _currentCoolDownDuration += 300;
      },
    );
  }

  void _startCoolDown() {
    _coolDownTimer?.cancel();
    _remainingCoolDownSeconds = _currentCoolDownDuration;

    _coolDownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (isClosed) {
        timer.cancel();
        return;
      }

      _remainingCoolDownSeconds--;

      if (_remainingCoolDownSeconds <= 0) {
        timer.cancel();
        _remainingCoolDownSeconds = 0;
      }

      emit(
        AuthState.otpResendCoolDown(
          remainingSeconds: _remainingCoolDownSeconds,
        ),
      );
    });
  }

  void resetCoolDown() {
    _coolDownTimer?.cancel();
    _currentCoolDownDuration = 300;
    _remainingCoolDownSeconds = 0;
  }

  Future<void> verifyEmail({required int userId, required String otp}) async {
    emit(AuthState.authLoading());
    final result = await _verifyEmail(userId, otp).run();

    if (isClosed) return;

    result.fold(
      (failure) {
        final String message;
        if (failure is UnprocessableContent) {
          message = failure.formattedErrors;
        } else {
          message = failure.toString();
        }
        emit(AuthState.authError(message));
      },
      (result) {
        emit(AuthState.emailVerified(user: result.user));
      },
    );
  }

  Future<void> verifyOtp({
    required int userId,
    required String code,
    required OtpVerificationType verificationType,
  }) async {
    emit(AuthState.authLoading());
    final result = await _verifyOtp(userId, code, verificationType).run();

    if (isClosed) return;

    result.fold(
      (failure) {
        final String message;
        if (failure is UnprocessableContent) {
          message = failure.formattedErrors;
        } else {
          message = failure.toString();
        }
        emit(AuthState.authError(message));
      },
      (result) async {
        await getIt<SharedPreferencesWithCache>().setBool(
          AppPreferences.shouldRedirectToHome,
          true,
        );
        emit(AuthState.authenticated(user: result.user, tokens: result.tokens));
      },
    );
  }
}
