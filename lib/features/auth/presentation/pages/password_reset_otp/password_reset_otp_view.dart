part of 'password_reset_otp_page.dart';

class _PasswordResetOtpView extends StatefulWidget {
  final int userId;
  final String email;

  const _PasswordResetOtpView({required this.userId, required this.email});

  @override
  State<_PasswordResetOtpView> createState() => _PasswordResetOtpViewState();
}

class _PasswordResetOtpViewState extends State<_PasswordResetOtpView> {
  final TextEditingController _otpController = TextEditingController();
  final FocusNode _otpFocusNode = FocusNode();

  @override
  void dispose() {
    _otpController.dispose();
    _otpFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            32.verticalSpace,
            _buildLockIcon(context),
            24.verticalSpace,
            _buildTitle(context),
            8.verticalSpace,
            _buildSubtitle(context),
            48.verticalSpace,
            _buildOtpInput(context),
            32.verticalSpace,
            _buildVerifyButton(context),
            24.verticalSpace,
          ],
        ),
      ),
    );
  }

  Widget _buildLockIcon(BuildContext context) {
    return Container(
      width: 64.w,
      height: 64.h,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.1),
        shape: BoxShape.circle,
      ),
      child: Center(
        child: Icon(
          LucideIcons.keyRound,
          size: 32.r,
          color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.7),
        ),
      ),
    );
  }

  Widget _buildTitle(BuildContext context) {
    return Text(
      AppStrings.verifyYourEmail,
      style: AppStyles.f32w700.copyWith(
        color: Theme.of(context).colorScheme.onSurface,
        letterSpacing: -0.64,
      ),
    ).tr();
  }

  Widget _buildSubtitle(BuildContext context) {
    return Text(
      AppStrings.enterTheCodeSentToYourEmail,
      style: AppStyles.f16w400.copyWith(
        color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.5),
        height: 1.5,
      ),
    ).tr();
  }

  Widget _buildOtpInput(BuildContext context) {
    final defaultPinTheme = PinTheme(
      width: 48.w,
      height: 48.h,
      textStyle: AppStyles.f16w600.copyWith(
        color: Theme.of(context).colorScheme.onSurface,
      ),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(
          color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.2),
        ),
      ),
    );

    final focusedPinTheme = defaultPinTheme.copyWith(
      decoration: defaultPinTheme.decoration?.copyWith(
        border: Border.all(
          color: Theme.of(context).colorScheme.primary,
          width: 2,
        ),
      ),
    );

    return Center(
      child: Pinput(
        controller: _otpController,
        focusNode: _otpFocusNode,
        length: 6,
        defaultPinTheme: defaultPinTheme,
        focusedPinTheme: focusedPinTheme,
        onCompleted: (pin) {
          _onVerifyPressed(context);
        },
      ),
    );
  }

  Widget _buildVerifyButton(BuildContext context) {
    return BlocBuilder<ForgotPasswordCubit, ForgotPasswordState>(
      builder: (context, state) {
        final isLoading = state.maybeWhen(
          loading: () => true,
          orElse: () => false,
        );
        return AuthElevatedButton(
          onPressed: () => _onVerifyPressed(context),
          text: AppStrings.verifyAndContinue.tr(),
          textStyle: AppStyles.f14w500.copyWith(
            color: Theme.of(context).colorScheme.onPrimary,
          ),
          buttonColor: Theme.of(context).colorScheme.primary,
          isLoading: isLoading,
        );
      },
    );
  }

  void _onVerifyPressed(BuildContext context) {
    final otp = _otpController.text;
    if (otp.length != 6) {
      AppToast.show(
        context: context,
        type: AppToastType.error,
        description: AppStrings.youMustEnter6Digits,
      );
      return;
    }
    final cubit = context.read<ForgotPasswordCubit>();
    if (cubit.isClosed) {
      AppToast.show(
        context: context,
        type: AppToastType.error,
        description: 'Session expired. Please retry the flow.',
      );
      return;
    }

    cubit.verifyOtp(widget.userId, otp);
  }
}
