import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/dependencies/injection_container.dart';
import '../../../../core/theme/app_styles.dart';
import '../../../../shared/presentation/cubit/session/session_cubit.dart';
import '../cubit/two_factor_auth/two_factor_auth_cubit.dart';

part '../widgets/two_factor_auth/method_card.dart';
part '../widgets/two_factor_auth/feature_item.dart';
part '../widgets/two_factor_auth/method_badge.dart';
part '../widgets/two_factor_auth/info_box.dart';
part '../widgets/two_factor_auth/password_verification_view.dart';
part '../widgets/two_factor_auth/email_setup_view.dart';
part '../widgets/two_factor_auth/authenticator_setup_view.dart';
part '../widgets/two_factor_auth/authenticator_code_entry_view.dart';
part '../widgets/two_factor_auth/setup_success_view.dart';
part '../widgets/two_factor_auth/disable_2fa_views.dart';
part '../widgets/two_factor_auth/backup_codes_view.dart';

class TwoFactorAuthPage extends StatelessWidget {
  const TwoFactorAuthPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Get user from SessionCubit
    final sessionState = context.watch<SessionCubit>().state;

    return sessionState.maybeWhen(
      authenticated: (user) {
        final is2FAEnabled = user.twoFactorEnabled;
        final currentMethod = user.twoFactorMethod;
        final userEmail = user.email;

        return BlocProvider(
          key: ValueKey('two_factor_${is2FAEnabled}_$currentMethod'),
          create: (context) => TwoFactorAuthCubit(
            enable2fa: getIt(),
            confirm2fa: getIt(),
            disable2fa: getIt(),
            updateCachedUser2FAStatus: getIt(),
            is2FAEnabled: is2FAEnabled,
            currentMethod: currentMethod,
            userEmail: userEmail,
            onTwoFactorStatusChanged: (enabled, method) {
              // Refresh the user from SessionCubit
              context.read<SessionCubit>().refreshUser();
            },
          ),
          child: BlocBuilder<TwoFactorAuthCubit, TwoFactorAuthState>(
            buildWhen: (previous, current) =>
                _getAppBarTitle(previous) != _getAppBarTitle(current),
            builder: (context, state) {
              return Scaffold(
                appBar: AppBar(
                  title: Text(
                    _getAppBarTitle(state),
                    style: AppStyles.f20w600.copyWith(
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
                  ),
                  shape: Border(
                    bottom: BorderSide(
                      color: Theme.of(
                        context,
                      ).colorScheme.onSurface.withValues(alpha: 0.1),
                      width: 1.r,
                    ),
                  ),
                ),
                body: SafeArea(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 24.w),
                    child: SingleChildScrollView(
                      child:
                          BlocBuilder<TwoFactorAuthCubit, TwoFactorAuthState>(
                            builder: (context, state) {
                              return _buildContent(
                                state,
                                currentMethod,
                                userEmail,
                              );
                            },
                          ),
                    ),
                  ),
                ),
              );
            },
          ),
        );
      },
      orElse: () =>
          const Scaffold(body: Center(child: CircularProgressIndicator())),
    );
  }

  Widget _buildContent(
    TwoFactorAuthState state,
    String? currentMethod,
    String userEmail,
  ) {
    return state.when(
      initial: (is2FAEnabled, method, email) {
        if (is2FAEnabled) {
          return _TwoFactorEnabledView(
            currentMethod: method ?? 'email',
            userEmail: email,
          );
        }
        return const _MethodSelectionView();
      },
      methodSelection: () => const _MethodSelectionView(),
      passwordVerification: (_) => const _PasswordVerificationView(),
      verifyingPassword: (_) => const _PasswordVerificationView(),
      emailSetup: (email) => _EmailSetupView(email: email),
      enablingEmail2FA: (email) => _EmailSetupView(email: email),
      emailSetupSuccess: (email, message) =>
          _SetupSuccessView(method: TwoFactorMethod.email, message: message),
      authenticatorSetup: (secretKey, qrCodeData, recoveryCodes) =>
          _AuthenticatorSetupView(secretKey: secretKey, qrCodeData: qrCodeData),
      confirmingAuthenticator: (secretKey) =>
          _AuthenticatorSetupView(secretKey: secretKey, qrCodeData: ''),
      authenticatorCodeEntry: (secretKey, recoveryCodes) =>
          _AuthenticatorCodeEntryView(secretKey: secretKey),
      verifyingAuthenticatorCode: (secretKey, recoveryCodes) =>
          _AuthenticatorCodeEntryView(secretKey: secretKey),
      authenticatorSetupSuccess: (recoveryCodes, message) => _SetupSuccessView(
        method: TwoFactorMethod.authenticator,
        message: message,
        recoveryCodes: recoveryCodes,
      ),
      backupCodesView: (recoveryCodes) =>
          _BackupCodesView(recoveryCodes: recoveryCodes),
      disablePasswordEntry: (method) =>
          _DisablePasswordView(currentMethod: method),
      disabling: (method) => _DisablePasswordView(currentMethod: method),
      disableSuccess: () => const _DisableSuccessView(),
      disableError: (method, message) =>
          _DisableErrorView(currentMethod: method, message: message),
      error: (method, message) => _ErrorView(method: method, message: message),
    );
  }

  String _getAppBarTitle(TwoFactorAuthState state) {
    return state.maybeWhen(
      emailSetup: (_) => AppStrings.emailVerification,
      enablingEmail2FA: (_) => AppStrings.emailVerification,
      emailSetupSuccess: (_, __) => AppStrings.twoFactorAuth,
      authenticatorSetup: (_, __, ___) => AppStrings.authenticatorApp,
      confirmingAuthenticator: (_) => AppStrings.authenticatorApp,
      authenticatorCodeEntry: (_, __) => AppStrings.authenticatorApp,
      verifyingAuthenticatorCode: (_, __) => AppStrings.authenticatorApp,
      authenticatorSetupSuccess: (_, __) => AppStrings.twoFactorAuth,
      backupCodesView: (_) => AppStrings.twoFactorAuth,
      orElse: () => AppStrings.twoFactorAuth,
    );
  }
}

class _MethodSelectionView extends StatelessWidget {
  const _MethodSelectionView();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        20.verticalSpace,
        _buildHeader(context),
        24.verticalSpace,
        _buildEmailMethodCard(context),
        16.verticalSpace,
        _buildAuthenticatorMethodCard(context),
        16.verticalSpace,
        const _InfoBox(),
      ],
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppStrings.choose2FAMethod,
          style: AppStyles.f18w600.copyWith(
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
        8.verticalSpace,
        Text(
          AppStrings.select2FAMethodDescription,
          style: AppStyles.f12w400.copyWith(
            color: Theme.of(
              context,
            ).colorScheme.onSurface.withValues(alpha: 0.5),
          ),
        ),
      ],
    );
  }

  Widget _buildEmailMethodCard(BuildContext context) {
    return _MethodCard(
      icon: LucideIcons.mail,
      title: AppStrings.emailMethod,
      badge: _MethodBadge.easiest(),
      description: "${AppStrings.emailMethodDescription}\nsarah.j@example.com",
      features: const [AppStrings.noSetupRequired],
      onTap: () {
        context.read<TwoFactorAuthCubit>().selectMethod(TwoFactorMethod.email);
      },
    );
  }

  Widget _buildAuthenticatorMethodCard(BuildContext context) {
    return _MethodCard(
      icon: LucideIcons.smartphone,
      title: AppStrings.authenticatorMethod,
      badge: _MethodBadge.mostSecure(context),
      description: AppStrings.authenticatorMethodDescription,
      features: const [AppStrings.worksOffline, AppStrings.timeBasedCodesTotp],
      onTap: () {
        context.read<TwoFactorAuthCubit>().selectMethod(
          TwoFactorMethod.authenticator,
        );
      },
    );
  }
}
