import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../../core/error/failure.dart';
import '../../../domain/usecases/change_password.dart';

part 'change_password_state.dart';
part 'change_password_cubit.freezed.dart';

class ChangePasswordCubit extends Cubit<ChangePasswordState> {
  final ChangePassword _changePassword;

  ChangePasswordCubit({required ChangePassword changePassword})
    : _changePassword = changePassword,
      super(const ChangePasswordState.initial());

  Future<void> changePassword({
    required String oldPassword,
    required String newPassword,
    required String newPasswordConfirmation,
  }) async {
    emit(const ChangePasswordState.loading());

    final result = await _changePassword(
      oldPassword,
      newPassword,
      newPasswordConfirmation,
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
        emit(ChangePasswordState.error(message));
      },
      (_) {
        emit(const ChangePasswordState.success());
      },
    );
  }
}
