part of 'otp_verification_page.dart';

class _OtpVerificationView extends StatefulWidget {
  final int _userId;
  final String _email;
  final OtpVerificationType _verificationType;

  const _OtpVerificationView({
    required int userId,
    required String email,
    required OtpVerificationType verificationType,
  }) : _userId = userId,
       _email = email,
       _verificationType = verificationType;

  @override
  State<_OtpVerificationView> createState() => _OtpVerificationViewState();
}

class _OtpVerificationViewState extends State<_OtpVerificationView> {
  final _otpController = TextEditingController();
  final _formKey = GlobalKey<FormBuilderState>();
  late final AuthCubit _authCubit;

  int _coolDownSeconds = 0;

  @override
  void initState() {
    super.initState();
    _authCubit = context.read<AuthCubit>();
  }

  @override
  void dispose() {
    _otpController.dispose();
    // Reset coolDown when leaving the page
    _authCubit.resetCoolDown();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(32.r),
      alignment: Alignment.center,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            _buildIcon(context),
            20.verticalSpace,
            _buildHeader(context),
            40.verticalSpace,
            _buildOtpFields(),
            40.verticalSpace,
            _buildVerifyButton(context),
            20.verticalSpace,
            _buildBackupCodesButton(context),
          ],
        ),
      ),
    );
  }

  Widget _buildOtpFields() => FormBuilder(
    key: _formKey,
    child: _OtpWidget(textController: _otpController),
  );

  Widget _buildIcon(BuildContext context) {
    return CircleAvatar(
      radius: 30.r,
      backgroundColor: Theme.of(
        context,
      ).colorScheme.onSurface.withValues(alpha: 0.1),
      child: Icon(
        LucideIcons.shield,
        size: 30.r,
        color: Theme.of(context).colorScheme.primaryFixedDim,
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    final String title;
    final String description;
    final bool isEmailRelated;

    switch (widget._verificationType) {
      case OtpVerificationType.emailVerification:
        title = AppStrings.verifyYourEmail;
        description = AppStrings.enterTheCodeSentToYourEmail;
        isEmailRelated = true;
        break;
      case OtpVerificationType.email2FA:
        title = AppStrings.twoFactorAuth;
        description = AppStrings.enterTheCodeSentToYourEmail;
        isEmailRelated = true;
        break;
      case OtpVerificationType.authenticator2FA:
        title = AppStrings.authenticatorCode;
        description = AppStrings.enterTheCodeFromYourAuthenticatorApp;
        isEmailRelated = false;
        break;
      case OtpVerificationType.recoveryCode:
        title = AppStrings.backupCode;
        description = AppStrings.enterYourBackupCode;
        isEmailRelated = false;
        break;
    }

    return Column(
      children: [
        Text(
          title,
          style: AppStyles.f28w700.copyWith(
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
        24.verticalSpace,
        Text(
          description,
          style: AppStyles.f14w400.copyWith(
            color: Theme.of(
              context,
            ).colorScheme.onSurface.withValues(alpha: 0.7),
          ),
        ),
        5.verticalSpace,
        // Show resend button and cool-down timer only for email related OTP
        if (isEmailRelated) _buildResendColumn(),
      ],
    );
  }

  Widget _buildResendColumn() {
    return BlocBuilder<AuthCubit, AuthState>(
      builder: (context, state) {
        // Update local coolDown state
        state.maybeWhen(
          otpResendCoolDown: (remainingSeconds) {
            if (_coolDownSeconds != remainingSeconds) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                if (mounted) {
                  setState(() {
                    _coolDownSeconds = remainingSeconds;
                  });
                }
              });
            }
          },
          otpEmailSent: (_, _, _, coolDownSeconds) {
            if (_coolDownSeconds == 0) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                if (mounted) {
                  setState(() {
                    _coolDownSeconds = coolDownSeconds;
                  });
                }
              });
            }
          },
          orElse: () {},
        );

        return Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  AppStrings.didNotGetIt,
                  style: AppStyles.f14w400.copyWith(
                    color: Theme.of(
                      context,
                    ).colorScheme.onSurface.withValues(alpha: 0.7),
                  ),
                ),
                _buildResendOtpEmailButton(context),
              ],
            ),
            if (_coolDownSeconds > 0) ...[
              4.verticalSpace,
              _buildCoolDownTimer(context),
            ],
          ],
        );
      },
    );
  }

  Widget _buildCoolDownTimer(BuildContext context) {
    return _CoolDownTimer(_coolDownSeconds);
  }

  Widget _buildResendOtpEmailButton(BuildContext context) {
    return _ResendOtpEmailButton(
      verificationType: widget._verificationType,
      email: widget._email,
      coolDownSeconds: _coolDownSeconds,
    );
  }

  Widget _buildVerifyButton(BuildContext context) {
    return BlocBuilder<AuthCubit, AuthState>(
      builder: (context, state) {
        return AuthElevatedButton(
          onPressed: () {
            final isValid = _validateOtp();
            if (isValid) {
              final otpCode = _otpController.text.trim();
              if (widget._verificationType ==
                  OtpVerificationType.emailVerification) {
                context.read<AuthCubit>().verifyEmail(
                  userId: widget._userId,
                  otp: otpCode,
                );
              } else {
                context.read<AuthCubit>().verifyOtp(
                  userId: widget._userId,
                  code: otpCode,
                  verificationType: widget._verificationType,
                );
              }
            }
          },
          text: AppStrings.verifyAndContinue,
          isLoading: state.maybeWhen(
            authLoading: () => true,
            orElse: () => false,
          ),
          textStyle: AppStyles.f16w500.copyWith(
            color: Theme.of(context).colorScheme.onPrimary,
          ),
          buttonColor: Theme.of(context).colorScheme.primary,
        );
      },
    );
  }

  bool _validateOtp() {
    if (_formKey.currentState?.saveAndValidate() ?? false) {
      return true;
    } else {
      return false;
    }
  }

  Widget _buildBackupCodesButton(BuildContext context) {
    if (widget._verificationType != OtpVerificationType.authenticator2FA) {
      return const SizedBox.shrink();
    }

    return TextButton(
      onPressed: () {
        context.pushNamed(
          AppRoutes.backupCode,
          extra: {'user_id': widget._userId, 'email': widget._email},
        );
      },
      child: Text(
        AppStrings.useBackupCodeInstead,
        style: AppStyles.f16w400.copyWith(
          color: Theme.of(context).colorScheme.onSurface,
        ),
      ),
    );
  }
}
