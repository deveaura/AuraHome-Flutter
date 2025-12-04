import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../../core/error/failure.dart';
import '../../../domain/usecases/forgot_password.dart';
import '../../../domain/usecases/reset_password.dart';
import '../../../domain/usecases/verify_otp.dart';

part 'forgot_password_state.dart';
part 'forgot_password_cubit.freezed.dart';

class ForgotPasswordCubit extends Cubit<ForgotPasswordState> {
  final ForgotPassword _forgotPassword;
  final VerifyOtp _verifyOtp;
  final ResetPassword _resetPassword;

  /// Stores the password reset token after OTP verification
  String? _passwordResetToken;

  /// Stores the email for reference
  String? _email;

  /// Stores the userId for OTP verification
  int? _userId;

  String? get email => _email;
  int? get userId => _userId;
  String? get passwordResetToken => _passwordResetToken;

  ForgotPasswordCubit({
    required ForgotPassword forgotPassword,
    required VerifyOtp verifyOtp,
    required ResetPassword resetPassword,
  }) : _forgotPassword = forgotPassword,
       _verifyOtp = verifyOtp,
       _resetPassword = resetPassword,
       super(const ForgotPasswordState.initial());

  /// Step 1: Send forgot password email with OTP
  Future<void> sendForgotPasswordEmail(String email) async {
    emit(const ForgotPasswordState.loading());
    _email = email;

    final result = await _forgotPassword(email).run();

    if (isClosed) return;

    result.fold(
      (failure) {
        final String message;
        if (failure is UnprocessableContent) {
          message = failure.formattedErrors;
        } else {
          message = failure.toString();
        }
        emit(ForgotPasswordState.error(message));
      },
      (userId) {
        _userId = userId;
        emit(ForgotPasswordState.otpSent(email: email, userId: userId));
      },
    );
  }

  /// Step 2: Verify OTP and get password reset token
  Future<void> verifyOtp(int userId, String otp) async {
    emit(const ForgotPasswordState.loading());

    final result = await _verifyOtp(userId, otp).run();

    if (isClosed) return;

    result.fold(
      (failure) {
        final String message;
        if (failure is UnprocessableContent) {
          message = failure.formattedErrors;
        } else {
          message = failure.toString();
        }
        emit(ForgotPasswordState.error(message));
      },
      (otpResult) {
        if (otpResult.isVerified && otpResult.passwordResetToken != null) {
          _passwordResetToken = otpResult.passwordResetToken;
          emit(
            ForgotPasswordState.otpVerified(
              passwordResetToken: otpResult.passwordResetToken!,
            ),
          );
        } else {
          emit(ForgotPasswordState.error(otpResult.message));
        }
      },
    );
  }

  /// Step 3: Reset password using the token
  Future<void> resetPassword({
    required String newPassword,
    required String newPasswordConfirmation,
  }) async {
    if (_passwordResetToken == null) {
      emit(
        const ForgotPasswordState.error(
          'Password reset token not found. Please verify OTP first.',
        ),
      );
      return;
    }

    emit(const ForgotPasswordState.loading());

    final result = await _resetPassword(
      token: _passwordResetToken!,
      newPassword: newPassword,
      newPasswordConfirmation: newPasswordConfirmation,
    ).run();

    if (isClosed) return;

    result.fold(
      (failure) {
        final String message;
        if (failure is UnprocessableContent) {
          message = failure.formattedErrors;
        } else {
          message = failure.toString();
        }
        emit(ForgotPasswordState.error(message));
      },
      (_) {
        emit(const ForgotPasswordState.passwordResetSuccess());
      },
    );
  }

  /// Reset state to initial
  void reset() {
    _passwordResetToken = null;
    _email = null;
    _userId = null;
    emit(const ForgotPasswordState.initial());
  }
}
