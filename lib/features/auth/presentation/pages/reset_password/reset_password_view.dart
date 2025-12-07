part of 'reset_password_page.dart';

class _ResetPasswordView extends StatefulWidget {
  const _ResetPasswordView();

  @override
  State<_ResetPasswordView> createState() => _ResetPasswordViewState();
}

class _ResetPasswordViewState extends State<_ResetPasswordView> {
  final _formKey = GlobalKey<FormBuilderState>();
  final TextEditingController _newPasswordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  bool _isLengthValid = false;
  bool _isUpperLowerValid = false;
  bool _isNumberValid = false;
  bool _isSpecialCharValid = false;

  @override
  @override
  void initState() {
    super.initState();
    _newPasswordController.addListener(_updatePasswordRequirements);
  }

  @override
  void dispose() {
    _newPasswordController.removeListener(_updatePasswordRequirements);
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            child: Padding(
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
                  _buildPasswordFields(context),
                  24.verticalSpace,
                  _buildPasswordRequirements(context),
                  24.verticalSpace,
                  _buildSecurityAlert(context),
                  24.verticalSpace,
                ],
              ),
            ),
          ),
        ),
        _buildBottomButton(context),
      ],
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
      AppStrings.resetPasswordTitle,
      style: AppStyles.f32w700.copyWith(
        color: Theme.of(context).colorScheme.onSurface,
        letterSpacing: -0.64,
      ),
    ).tr();
  }

  Widget _buildSubtitle(BuildContext context) {
    return Text(
      AppStrings.resetPasswordSubtitle,
      style: AppStyles.f16w400.copyWith(
        color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.5),
        height: 1.5,
      ),
    ).tr();
  }

  Widget _buildPasswordFields(BuildContext context) {
    return FormBuilder(
      key: _formKey,
      child: Column(
        children: [
          AuthTextFormField(
            controller: _newPasswordController,
            name: AppStrings.newPassword,
            label: AppStrings.newPassword.tr(),
            hint: AppStrings.enterNewPassword.tr(),
            obscureText: true,
            validator: FormBuilderValidators.compose([
              FormBuilderValidators.required(),
              FormBuilderValidators.minLength(8),
            ]),
            onChanged: (value) => _updatePasswordRequirements(),
          ),
          24.verticalSpace,
          AuthTextFormField(
            controller: _confirmPasswordController,
            name: AppStrings.confirmPassword,
            label: AppStrings.confirmPassword.tr(),
            hint: AppStrings.reEnterNewPassword.tr(),
            obscureText: true,
            validator: FormBuilderValidators.compose([
              FormBuilderValidators.required(),
              (value) {
                final newPassword = _newPasswordController.text;
                if (value != newPassword) {
                  return AppStrings.errorPasswordMismatch.tr();
                }
                return null;
              },
            ]),
            onChanged: (value) => setState(() {}),
          ),
        ],
      ),
    );
  }

  Widget _buildPasswordRequirements(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(top: 8.h),
          child: Text(
            AppStrings.passwordMustContain,
            style: AppStyles.f14w400.copyWith(
              color: Theme.of(
                context,
              ).colorScheme.onSurface.withValues(alpha: 0.5),
            ),
          ).tr(),
        ),
        12.verticalSpace,
        _buildRequirementItem(
          context,
          AppStrings.atLeast8Characters,
          _isLengthValid,
        ),
        12.verticalSpace,
        _buildRequirementItem(
          context,
          AppStrings.uppercaseAndLowercaseLetters,
          _isUpperLowerValid,
        ),
        12.verticalSpace,
        _buildRequirementItem(
          context,
          AppStrings.atLeastOneNumber,
          _isNumberValid,
        ),
        12.verticalSpace,
        _buildRequirementItem(
          context,
          AppStrings.atLeastOneSpecialCharacter,
          _isSpecialCharValid,
        ),
      ],
    );
  }

  void _updatePasswordRequirements() {
    final pw = _newPasswordController.text;
    final newIsLength = pw.length >= 8;
    final newIsUpperLower =
        pw.contains(RegExp(r'[A-Z]')) && pw.contains(RegExp(r'[a-z]'));
    final newIsNumber = pw.contains(RegExp(r'\d'));
    final newIsSpecial = pw.contains(RegExp(r'[^A-Za-z0-9]'));

    setState(() {
      _isLengthValid = newIsLength;
      _isUpperLowerValid = newIsUpperLower;
      _isNumberValid = newIsNumber;
      _isSpecialCharValid = newIsSpecial;
    });
  }

  Widget _buildRequirementItem(
    BuildContext context,
    String text,
    bool fulfilled,
  ) {
    return Row(
      children: [
        Container(
          width: 20.w,
          height: 20.h,
          decoration: BoxDecoration(
            color: Theme.of(
              context,
            ).colorScheme.onSurface.withValues(alpha: 0.05),
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Container(
              width: 6.w,
              height: 6.h,
              decoration: BoxDecoration(
                color: (fulfilled)
                    ? AppColors.safeGreenColor
                    : Theme.of(
                        context,
                      ).colorScheme.onSurface.withValues(alpha: 0.5),
                shape: BoxShape.circle,
              ),
            ),
          ),
        ),
        8.horizontalSpace,
        Text(
          text,
          style: AppStyles.f14w400.copyWith(
            color: (fulfilled)
                ? AppColors.safeGreenColor
                : Theme.of(
                    context,
                  ).colorScheme.onSurface.withValues(alpha: 0.5),
          ),
        ).tr(),
      ],
    );
  }

  Widget _buildSecurityAlert(BuildContext context) {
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
              AppStrings.resetPasswordAlert,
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

  Widget _buildBottomButton(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        left: 24.w,
        right: 24.w,
        top: 16.h,
        bottom: 24.h,
      ),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        border: Border(
          top: BorderSide(
            width: 0.8.r,
            color: Theme.of(
              context,
            ).colorScheme.onSurface.withValues(alpha: 0.1),
          ),
        ),
      ),
      child: BlocBuilder<ForgotPasswordCubit, ForgotPasswordState>(
        builder: (context, state) {
          final isLoading = state.maybeWhen(
            loading: () => true,
            orElse: () => false,
          );
          return AuthElevatedButton(
            onPressed: () => _onResetButtonPressed(context),
            text: AppStrings.resetPassword.tr(),
            textStyle: AppStyles.f14w500.copyWith(
              color: Theme.of(context).colorScheme.onPrimary,
            ),
            buttonColor: Theme.of(context).colorScheme.primary,
            isLoading: isLoading,
          );
        },
      ),
    );
  }

  void _onResetButtonPressed(BuildContext context) {
    final isValid = _formKey.currentState?.saveAndValidate();
    if (isValid != true) return;
    final formValues = _formKey.currentState!.value;
    final newPassword = formValues[AppStrings.newPassword] as String;
    final confirmPassword = formValues[AppStrings.confirmPassword] as String;
    context.read<ForgotPasswordCubit>().resetPassword(
      newPassword: newPassword,
      newPasswordConfirmation: confirmPassword,
    );
  }
}
