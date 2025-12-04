part of '../../pages/two_factor_auth_page.dart';

class _PasswordVerificationView extends StatefulWidget {
  const _PasswordVerificationView();

  @override
  State<_PasswordVerificationView> createState() =>
      _PasswordVerificationViewState();
}

class _PasswordVerificationViewState extends State<_PasswordVerificationView> {
  final _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        20.verticalSpace,
        _buildSecurityInfoBox(context),
        24.verticalSpace,
        _buildPasswordCard(context),
      ],
    );
  }

  Widget _buildSecurityInfoBox(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            LucideIcons.shieldCheck,
            size: 20.sp,
            color: Theme.of(
              context,
            ).colorScheme.onSurface.withValues(alpha: 0.7),
          ),
          12.horizontalSpace,
          Expanded(
            child: Text(
              AppStrings.twoFactorSecurityInfo,
              style: AppStyles.f12w400.copyWith(
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPasswordCard(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(24.r),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.1),
          width: 1.r,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildCardHeader(context),
          48.verticalSpace,
          _buildPasswordForm(context),
        ],
      ),
    );
  }

  Widget _buildCardHeader(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppStrings.verifyYourPassword,
          style: AppStyles.f18w600.copyWith(
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
        8.verticalSpace,
        Text(
          AppStrings.verifyPasswordDescription,
          style: AppStyles.f12w400.copyWith(
            color: Theme.of(
              context,
            ).colorScheme.onSurface.withValues(alpha: 0.5),
          ),
        ),
      ],
    );
  }

  Widget _buildPasswordForm(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildPasswordLabel(context),
          8.verticalSpace,
          _buildPasswordField(context),
          16.verticalSpace,
          _buildContinueButton(context),
        ],
      ),
    );
  }

  Widget _buildPasswordLabel(BuildContext context) {
    return Text(
      AppStrings.currentPassword,
      style: AppStyles.f14w500.copyWith(
        color: Theme.of(context).colorScheme.onSurface,
      ),
    );
  }

  Widget _buildPasswordField(BuildContext context) {
    return BlocBuilder<TwoFactorAuthCubit, TwoFactorAuthState>(
      builder: (context, state) {
        final isLoading = state.maybeWhen(
          verifyingPassword: (_) => true,
          orElse: () => false,
        );
        return TextFormField(
          controller: _passwordController,
          obscureText: true,
          enabled: !isLoading,
          style: AppStyles.f14w400.copyWith(
            color: Theme.of(context).colorScheme.onSurface,
          ),
          decoration: InputDecoration(
            hintText: AppStrings.enterYourPassword,
            hintStyle: AppStyles.f14w400.copyWith(
              color: Theme.of(
                context,
              ).colorScheme.onSurface.withValues(alpha: 0.5),
            ),
            filled: true,
            fillColor: Theme.of(
              context,
            ).colorScheme.onSurface.withValues(alpha: 0.03),
            contentPadding: EdgeInsets.symmetric(
              horizontal: 12.w,
              vertical: 10.h,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.r),
              borderSide: BorderSide(
                color: Theme.of(
                  context,
                ).colorScheme.onSurface.withValues(alpha: 0.1),
                width: 1.r,
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.r),
              borderSide: BorderSide(
                color: Theme.of(
                  context,
                ).colorScheme.onSurface.withValues(alpha: 0.1),
                width: 1.r,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.r),
              borderSide: BorderSide(
                color: Theme.of(context).colorScheme.primary,
                width: 1.r,
              ),
            ),
          ),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return AppStrings.errorEmpty;
            }
            return null;
          },
        );
      },
    );
  }

  Widget _buildContinueButton(BuildContext context) {
    return BlocBuilder<TwoFactorAuthCubit, TwoFactorAuthState>(
      builder: (context, state) {
        final isLoading = state.maybeWhen(
          verifyingPassword: (_) => true,
          orElse: () => false,
        );
        return SizedBox(
          width: double.infinity,
          height: 48.h,
          child: ElevatedButton(
            onPressed: isLoading
                ? null
                : () {
                    if (_formKey.currentState?.validate() ?? false) {
                      context
                          .read<TwoFactorAuthCubit>()
                          .verifyPasswordAndEnable2fa(_passwordController.text);
                    }
                  },
            style: ElevatedButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.onSurface,
              foregroundColor: Theme.of(context).colorScheme.surface,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8.r),
              ),
              elevation: 0,
            ),
            child: isLoading
                ? SizedBox(
                    width: 20.r,
                    height: 20.r,
                    child: CircularProgressIndicator(
                      strokeWidth: 2.r,
                      color: Theme.of(context).colorScheme.surface,
                    ),
                  )
                : Text(
                    AppStrings.continueText,
                    style: AppStyles.f14w500.copyWith(
                      color: Theme.of(context).colorScheme.surface,
                    ),
                  ),
          ),
        );
      },
    );
  }
}
