import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../../core/dependencies/injection_container.dart';
import '../../../../auth/auth.dart';

part 'two_factor_auth_state.dart';
part 'two_factor_auth_cubit.freezed.dart';

class TwoFactorAuthCubit extends Cubit<TwoFactorAuthState> {
  final Enable2fa _enable2fa;
  final Confirm2fa _confirm2fa;
  final Disable2fa _disable2fa;
  final GetUser _getUser;
  final UpdateCachedUser2FAStatus _updateCachedUser2FAStatus;

  /// Callback to notify parent (SessionCubit) when 2FA status changes
  final void Function(bool enabled, String? method)? onTwoFactorStatusChanged;

  TwoFactorAuthCubit({
    required bool is2FAEnabled,
    String? currentMethod,
    String? userEmail,
    Enable2fa? enable2fa,
    Confirm2fa? confirm2fa,
    Disable2fa? disable2fa,
    GetUser? getUser,
    UpdateCachedUser2FAStatus? updateCachedUser2FAStatus,
    this.onTwoFactorStatusChanged,
  }) : _enable2fa = enable2fa ?? getIt<Enable2fa>(),
       _confirm2fa = confirm2fa ?? getIt<Confirm2fa>(),
       _disable2fa = disable2fa ?? getIt<Disable2fa>(),
       _getUser = getUser ?? getIt<GetUser>(),
       _updateCachedUser2FAStatus =
           updateCachedUser2FAStatus ?? getIt<UpdateCachedUser2FAStatus>(),
       super(
         TwoFactorAuthState.initial(
           is2FAEnabled: is2FAEnabled,
           currentMethod: currentMethod,
           userEmail: userEmail,
         ),
       );

  void selectMethod(TwoFactorMethod method) {
    emit(TwoFactorAuthState.passwordVerification(selectedMethod: method));
  }

  void goBackToMethodSelection() {
    emit(const TwoFactorAuthState.methodSelection());
  }

  void goBackToInitial({
    required bool is2FAEnabled,
    String? currentMethod,
    String? userEmail,
  }) {
    emit(
      TwoFactorAuthState.initial(
        is2FAEnabled: is2FAEnabled,
        currentMethod: currentMethod,
        userEmail: userEmail,
      ),
    );
  }

  /// Called when user wants to disable 2FA - shows password entry
  void startDisable2FA() {
    final currentState = state;
    if (currentState is! _Initial || !currentState.is2FAEnabled) return;

    emit(
      TwoFactorAuthState.disablePasswordEntry(
        currentMethod: currentState.currentMethod ?? 'email',
      ),
    );
  }

  /// Cancel disable 2FA and go back to initial state
  void cancelDisable2FA() {
    final currentState = state;
    String? method;
    if (currentState is _DisablePasswordEntry) {
      method = currentState.currentMethod;
    } else if (currentState is _DisableError) {
      method = currentState.currentMethod;
    }

    emit(TwoFactorAuthState.initial(is2FAEnabled: true, currentMethod: method));
  }

  Future<void> verifyPasswordAndEnable2fa(String password) async {
    final currentState = state;
    if (currentState is! _PasswordVerification) return;

    emit(
      TwoFactorAuthState.verifyingPassword(
        selectedMethod: currentState.selectedMethod,
      ),
    );

    // Get the method string for API
    final methodString = currentState.selectedMethod == TwoFactorMethod.email
        ? 'email'
        : 'app';

    // Call the enable 2FA API
    final result = await _enable2fa(
      method: methodString,
      password: password,
    ).run();

    if (isClosed) return;

    result.fold(
      (failure) {
        emit(
          TwoFactorAuthState.error(
            selectedMethod: currentState.selectedMethod,
            message: failure.toString(),
          ),
        );
      },
      (enable2faResult) {
        enable2faResult.when(
          emailEnabled: (method, message) async {
            // Update local cache
            await _updateCachedUser2FAStatus(
              twoFactorEnabled: true,
              twoFactorMethod: 'email',
            );

            // Notify parent
            onTwoFactorStatusChanged?.call(true, 'email');

            // Get user email for display
            final user = await _getUser();
            if (isClosed) return;

            emit(
              TwoFactorAuthState.emailSetupSuccess(
                email: user?.email ?? '',
                message: message,
              ),
            );
          },
          appSetupRequired:
              (method, secret, qrCodeUrl, recoveryCodes, message) {
                emit(
                  TwoFactorAuthState.authenticatorSetup(
                    secretKey: secret,
                    qrCodeData: qrCodeUrl,
                    recoveryCodes: recoveryCodes,
                  ),
                );
              },
        );
      },
    );
  }

  void confirmAuthenticatorScanned() {
    final currentState = state;
    if (currentState is! _AuthenticatorSetup) return;

    emit(
      TwoFactorAuthState.authenticatorCodeEntry(
        secretKey: currentState.secretKey,
        recoveryCodes: currentState.recoveryCodes,
      ),
    );
  }

  Future<void> verifyAuthenticatorCode(String code) async {
    final currentState = state;
    if (currentState is! _AuthenticatorCodeEntry) return;

    emit(
      TwoFactorAuthState.verifyingAuthenticatorCode(
        secretKey: currentState.secretKey,
        recoveryCodes: currentState.recoveryCodes,
      ),
    );
    // Call the confirm 2FA API
    final result = await _confirm2fa(code: code).run();

    if (isClosed) return;

    result.fold(
      (failure) {
        emit(
          TwoFactorAuthState.error(
            selectedMethod: TwoFactorMethod.authenticator,
            message: failure.toString(),
          ),
        );
      },
      (_) async {
        // Update local cache
        await _updateCachedUser2FAStatus(
          twoFactorEnabled: true,
          twoFactorMethod: 'app',
        );

        // Don't notify parent yet - wait until user confirms backup codes are saved
        // This prevents the BlocProvider from being recreated mid-flow

        if (isClosed) return;

        // Navigate to backup codes view instead of success screen
        emit(
          TwoFactorAuthState.backupCodesView(
            recoveryCodes: currentState.recoveryCodes,
          ),
        );
      },
    );
  }

  /// Called when user confirms they've saved backup codes and wants to continue
  void continueFromBackupCodes() {
    // Notify parent to refresh user data now that setup is complete
    onTwoFactorStatusChanged?.call(true, 'app');

    // Navigate back to initial state with 2FA enabled
    emit(
      TwoFactorAuthState.initial(
        is2FAEnabled: true,
        currentMethod: 'app',
        userEmail: null,
      ),
    );
  }

  Future<void> enableEmail2FA() async {
    final currentState = state;
    if (currentState is! _EmailSetup) return;

    emit(TwoFactorAuthState.enablingEmail2FA(email: currentState.email));

    // Get user email for the API call
    final user = await _getUser();
    if (user == null) {
      if (isClosed) return;
      emit(
        TwoFactorAuthState.error(
          selectedMethod: TwoFactorMethod.email,
          message: 'Unable to get user information',
        ),
      );
      return;
    }

    // Note: For email method, enable2fa is called in verifyPasswordAndEnable2fa
    // This method is for the case when we want to re-enable after viewing the setup screen
    if (isClosed) return;
    emit(TwoFactorAuthState.emailSetup(email: user.email));
  }

  /// Go back to error state to password verification to retry
  void retryAfterError() {
    final currentState = state;
    if (currentState is! _Error) return;

    emit(
      TwoFactorAuthState.passwordVerification(
        selectedMethod: currentState.selectedMethod,
      ),
    );
  }

  /// Retry after disable error
  void retryDisableAfterError() {
    final currentState = state;
    if (currentState is! _DisableError) return;

    emit(
      TwoFactorAuthState.disablePasswordEntry(
        currentMethod: currentState.currentMethod,
      ),
    );
  }

  /// Disable two-factor authentication
  Future<void> disableWithPassword(String password) async {
    final currentState = state;
    if (currentState is! _DisablePasswordEntry) return;

    emit(
      TwoFactorAuthState.disabling(currentMethod: currentState.currentMethod),
    );

    final result = await _disable2fa(password: password).run();

    if (isClosed) return;

    result.fold(
      (failure) {
        emit(
          TwoFactorAuthState.disableError(
            currentMethod: currentState.currentMethod,
            message: failure.toString(),
          ),
        );
      },
      (_) async {
        // Update local cache
        await _updateCachedUser2FAStatus(
          twoFactorEnabled: false,
          twoFactorMethod: null,
        );

        // Notify parent
        onTwoFactorStatusChanged?.call(false, null);

        if (isClosed) return;

        emit(const TwoFactorAuthState.disableSuccess());
      },
    );
  }
}
