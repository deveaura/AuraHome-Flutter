part of 'forgot_password_page.dart';

class _ForgotPasswordView extends StatelessWidget {
  _ForgotPasswordView();

  final _formKey = GlobalKey<FormBuilderState>();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                16.verticalSpace,
                _buildBackButton(context),
                16.verticalSpace,
                _buildLockIcon(context),
                16.verticalSpace,
                _buildTitle(context),
                8.verticalSpace,
                _buildSubtitle(context),
                32.verticalSpace,
                _buildAlertBox(context),
                32.verticalSpace,
                _buildEmailField(context),
                24.verticalSpace,
                _buildSendButton(context),
                24.verticalSpace,
                _buildBackToLoginButton(context),
                60.verticalSpace,
                _buildHelpText(context),
                24.verticalSpace,
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBackButton(BuildContext context) {
    return GestureDetector(
      onTap: () => context.pop(),
      child: Container(
        width: 40.w,
        height: 40.h,
        padding: EdgeInsets.all(8.r),
        child: Icon(
          LucideIcons.arrowLeft,
          size: 24.r,
          color: Theme.of(context).colorScheme.onSurface,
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
          LucideIcons.lock,
          size: 32.r,
          color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.7),
        ),
      ),
    );
  }

  Widget _buildTitle(BuildContext context) {
    return Text(
      AppStrings.forgotPasswordTitle,
      style: AppStyles.f32w700.copyWith(
        color: Theme.of(context).colorScheme.onSurface,
        letterSpacing: -0.64,
      ),
    ).tr();
  }

  Widget _buildSubtitle(BuildContext context) {
    return Text(
      AppStrings.forgotPasswordSubtitle,
      style: AppStyles.f16w400.copyWith(
        color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.5),
        height: 1.5,
      ),
    ).tr();
  }

  Widget _buildAlertBox(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 16.w),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.05),
        border: Border.all(
          width: 0.8.r,
          color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.2),
        ),
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(top: 2.h),
            child: Icon(
              LucideIcons.circleAlert,
              size: 16.r,
              color: Theme.of(
                context,
              ).colorScheme.onSurface.withValues(alpha: 0.5),
            ),
          ),
          12.horizontalSpace,
          Expanded(
            child: Text(
              AppStrings.forgotPasswordAlert,
              style: AppStyles.f14w400.copyWith(
                color: Theme.of(
                  context,
                ).colorScheme.onSurface.withValues(alpha: 0.5),
                height: 1.43,
              ),
            ).tr(),
          ),
        ],
      ),
    );
  }

  Widget _buildEmailField(BuildContext context) {
    return FormBuilder(
      key: _formKey,
      child: AuthTextFormField(
        name: AppStrings.email,
        label: AppStrings.emailAddress.tr(),
        hint: AppStrings.emailPlaceholder.tr(),
        keyboardType: TextInputType.emailAddress,
        validator: FormBuilderValidators.compose([
          FormBuilderValidators.required(),
          FormBuilderValidators.email(
            errorText: AppStrings.invalidEmailError.tr(),
          ),
        ]),
      ),
    );
  }

  Widget _buildSendButton(BuildContext context) {
    return BlocBuilder<ForgotPasswordCubit, ForgotPasswordState>(
      builder: (context, state) {
        final isLoading = state.maybeWhen(
          loading: () => true,
          orElse: () => false,
        );
        return AuthElevatedButton(
          onPressed: () => _onSendButtonPressed(context),
          text: AppStrings.sendResetInstructions.tr(),
          textStyle: AppStyles.f14w500.copyWith(
            color: Theme.of(context).colorScheme.onPrimary,
          ),
          buttonColor: Theme.of(context).colorScheme.primary,
          isLoading: isLoading,
        );
      },
    );
  }

  void _onSendButtonPressed(BuildContext context) {
    final isValid = _formKey.currentState?.saveAndValidate();
    if (isValid != true) return;
    final formValues = _formKey.currentState!.value;
    final email = formValues[AppStrings.email] as String;
    context.read<ForgotPasswordCubit>().sendForgotPasswordEmail(email);
  }

  Widget _buildBackToLoginButton(BuildContext context) {
    return Center(
      child: TextButton(
        onPressed: () => context.pop(),
        style: TextButton.styleFrom(
          padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 2.h),
          minimumSize: Size.zero,
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        ),
        child: Text(
          AppStrings.backToLogin,
          style: AppStyles.f14w400.copyWith(
            color: Theme.of(
              context,
            ).colorScheme.onSurface.withValues(alpha: 0.5),
          ),
        ).tr(),
      ),
    );
  }

  Widget _buildHelpText(BuildContext context) {
    return Center(
      child: Text(
        AppStrings.needHelpContactAdmin,
        style: AppStyles.f12w400.copyWith(
          color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.5),
        ),
        textAlign: TextAlign.center,
      ).tr(),
    );
  }
}
