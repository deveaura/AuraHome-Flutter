part of '../../pages/two_factor_auth_page.dart';

class _TwoFactorEnabledView extends StatelessWidget {
  final String currentMethod;
  final String? userEmail;

  const _TwoFactorEnabledView({required this.currentMethod, this.userEmail});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        20.verticalSpace,
        _buildStatusCard(context),
        24.verticalSpace,
        _buildMethodInfo(context),
        24.verticalSpace,
        _buildDisableSection(context),
      ],
    );
  }

  Widget _buildStatusCard(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20.r),
      decoration: BoxDecoration(
        color: Colors.green.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: Colors.green.withValues(alpha: 0.3),
          width: 1.r,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 48.r,
            height: 48.r,
            decoration: BoxDecoration(
              color: Colors.green.withValues(alpha: 0.2),
              shape: BoxShape.circle,
            ),
            child: Icon(
              LucideIcons.shieldCheck,
              size: 24.sp,
              color: Colors.green,
            ),
          ),
          16.horizontalSpace,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppStrings.twoFactorAuth,
                  style: AppStyles.f16w600.copyWith(
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
                4.verticalSpace,
                Text(
                  AppStrings.twoFactorCurrentlyEnabled,
                  style: AppStyles.f12w400.copyWith(
                    color: Colors.green.shade700,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMethodInfo(BuildContext context) {
    final methodName = currentMethod == 'app'
        ? AppStrings.authenticatorMethod
        : AppStrings.emailMethod;
    final methodIcon = currentMethod == 'app'
        ? LucideIcons.smartphone
        : LucideIcons.mail;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.1),
          width: 1.r,
        ),
      ),
      child: Row(
        children: [
          Icon(
            methodIcon,
            size: 20.sp,
            color: Theme.of(context).colorScheme.primary,
          ),
          12.horizontalSpace,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppStrings.currentMethod2FA,
                  style: AppStyles.f12w400.copyWith(
                    color: Theme.of(
                      context,
                    ).colorScheme.onSurface.withValues(alpha: 0.6),
                  ),
                ),
                4.verticalSpace,
                Text(
                  methodName,
                  style: AppStyles.f14w500.copyWith(
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
                if (currentMethod == 'email' && userEmail != null) ...[
                  2.verticalSpace,
                  Text(
                    userEmail!,
                    style: AppStyles.f12w400.copyWith(
                      color: Theme.of(
                        context,
                      ).colorScheme.onSurface.withValues(alpha: 0.5),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDisableSection(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: Colors.red.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: Colors.red.withValues(alpha: 0.2),
          width: 1.r,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                LucideIcons.triangleAlert,
                size: 16.sp,
                color: Colors.red.shade600,
              ),
              8.horizontalSpace,
              Text(
                AppStrings.disable2FA,
                style: AppStyles.f14w500.copyWith(color: Colors.red.shade600),
              ),
            ],
          ),
          8.verticalSpace,
          Text(
            AppStrings.disable2FADescription,
            style: AppStyles.f12w400.copyWith(
              color: Theme.of(
                context,
              ).colorScheme.onSurface.withValues(alpha: 0.7),
            ),
          ),
          16.verticalSpace,
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: () {
                context.read<TwoFactorAuthCubit>().startDisable2FA();
              },
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.red.shade600,
                side: BorderSide(color: Colors.red.shade400, width: 1.r),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.r),
                ),
                padding: EdgeInsets.symmetric(vertical: 12.h),
              ),
              child: Text(AppStrings.disable2FA, style: AppStyles.f14w500),
            ),
          ),
        ],
      ),
    );
  }
}

class _DisablePasswordView extends StatefulWidget {
  final String currentMethod;

  const _DisablePasswordView({required this.currentMethod});

  @override
  State<_DisablePasswordView> createState() => _DisablePasswordViewState();
}

class _DisablePasswordViewState extends State<_DisablePasswordView> {
  final _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _obscurePassword = true;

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
        _buildHeader(context),
        24.verticalSpace,
        _buildPasswordForm(context),
      ],
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: Colors.red.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Row(
        children: [
          Icon(LucideIcons.shieldOff, size: 24.sp, color: Colors.red.shade600),
          12.horizontalSpace,
          Expanded(
            child: Text(
              AppStrings.enterPasswordToDisable,
              style: AppStyles.f14w400.copyWith(
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPasswordForm(BuildContext context) {
    return Form(
      key: _formKey,
      child: Container(
        padding: EdgeInsets.all(20.r),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(
            color: Theme.of(
              context,
            ).colorScheme.onSurface.withValues(alpha: 0.1),
            width: 1.r,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppStrings.currentPassword,
              style: AppStyles.f14w500.copyWith(
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
            8.verticalSpace,
            BlocBuilder<TwoFactorAuthCubit, TwoFactorAuthState>(
              builder: (context, state) {
                final isLoading = state.maybeWhen(
                  disabling: (_) => true,
                  orElse: () => false,
                );
                return TextFormField(
                  controller: _passwordController,
                  obscureText: _obscurePassword,
                  enabled: !isLoading,
                  style: AppStyles.f14w400.copyWith(
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                  decoration: InputDecoration(
                    hintText: AppStrings.enterYourPassword,
                    hintStyle: AppStyles.f14w400.copyWith(
                      color: Theme.of(
                        context,
                      ).colorScheme.onSurface.withValues(alpha: 0.4),
                    ),
                    suffixIcon: IconButton(
                      icon: Icon(
                        _obscurePassword ? LucideIcons.eyeOff : LucideIcons.eye,
                        size: 20.sp,
                      ),
                      onPressed: () {
                        setState(() {
                          _obscurePassword = !_obscurePassword;
                        });
                      },
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return AppStrings.enterYourPassword;
                    }
                    return null;
                  },
                );
              },
            ),
            24.verticalSpace,
            _buildButtons(context),
          ],
        ),
      ),
    );
  }

  Widget _buildButtons(BuildContext context) {
    return BlocBuilder<TwoFactorAuthCubit, TwoFactorAuthState>(
      builder: (context, state) {
        final isLoading = state.maybeWhen(
          disabling: (_) => true,
          orElse: () => false,
        );

        return Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: isLoading
                    ? null
                    : () {
                        context.read<TwoFactorAuthCubit>().cancelDisable2FA();
                      },
                style: OutlinedButton.styleFrom(
                  foregroundColor: Theme.of(context).colorScheme.onSurface,
                  side: BorderSide(
                    color: Theme.of(
                      context,
                    ).colorScheme.onSurface.withValues(alpha: 0.3),
                    width: 1.r,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  padding: EdgeInsets.symmetric(vertical: 12.h),
                ),
                child: Text(AppStrings.cancel, style: AppStyles.f14w500),
              ),
            ),
            12.horizontalSpace,
            Expanded(
              child: ElevatedButton(
                onPressed: isLoading
                    ? null
                    : () {
                        if (_formKey.currentState?.validate() ?? false) {
                          context
                              .read<TwoFactorAuthCubit>()
                              .disableWithPassword(_passwordController.text);
                        }
                      },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red.shade600,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  padding: EdgeInsets.symmetric(vertical: 12.h),
                  elevation: 0,
                ),
                child: isLoading
                    ? SizedBox(
                        width: 20.r,
                        height: 20.r,
                        child: CircularProgressIndicator(
                          strokeWidth: 2.r,
                          valueColor: const AlwaysStoppedAnimation<Color>(
                            Colors.white,
                          ),
                        ),
                      )
                    : Text(AppStrings.disable2FA, style: AppStyles.f14w500),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _DisableSuccessView extends StatelessWidget {
  const _DisableSuccessView();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        32.verticalSpace,
        _buildIcon(context),
        24.verticalSpace,
        _buildTitle(context),
        16.verticalSpace,
        _buildDescription(context),
        32.verticalSpace,
        _buildEnableButton(context),
        16.verticalSpace,
        _buildDoneButton(context),
        24.verticalSpace,
      ],
    );
  }

  Widget _buildIcon(BuildContext context) {
    return Container(
      width: 80.r,
      height: 80.r,
      decoration: BoxDecoration(
        color: Colors.orange.withValues(alpha: 0.1),
        shape: BoxShape.circle,
      ),
      child: Icon(LucideIcons.shieldOff, size: 40.sp, color: Colors.orange),
    );
  }

  Widget _buildTitle(BuildContext context) {
    return Text(
      AppStrings.twoFactorDisabled,
      style: AppStyles.f20w600.copyWith(
        color: Theme.of(context).colorScheme.onSurface,
      ),
      textAlign: TextAlign.center,
    );
  }

  Widget _buildDescription(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Text(
        AppStrings.twoFactorDisabledDescription,
        style: AppStyles.f14w400.copyWith(
          color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.7),
        ),
        textAlign: TextAlign.center,
      ),
    );
  }

  Widget _buildEnableButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 48.h,
      child: ElevatedButton(
        onPressed: () {
          context.read<TwoFactorAuthCubit>().goBackToInitial(
            is2FAEnabled: false,
            currentMethod: null,
          );
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: Theme.of(context).colorScheme.primary,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.r),
          ),
          elevation: 0,
        ),
        child: Text(
          AppStrings.enableNow,
          style: AppStyles.f14w500.copyWith(color: Colors.white),
        ),
      ),
    );
  }

  Widget _buildDoneButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 48.h,
      child: OutlinedButton(
        onPressed: () {
          Navigator.of(context).pop();
        },
        style: OutlinedButton.styleFrom(
          foregroundColor: Theme.of(context).colorScheme.onSurface,
          side: BorderSide(
            color: Theme.of(
              context,
            ).colorScheme.onSurface.withValues(alpha: 0.3),
            width: 1.r,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.r),
          ),
        ),
        child: Text(AppStrings.done, style: AppStyles.f14w500),
      ),
    );
  }
}

class _DisableErrorView extends StatelessWidget {
  final String currentMethod;
  final String message;

  const _DisableErrorView({required this.currentMethod, required this.message});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        32.verticalSpace,
        _buildErrorIcon(context),
        24.verticalSpace,
        _buildTitle(context),
        16.verticalSpace,
        _buildErrorMessage(context),
        32.verticalSpace,
        _buildButtons(context),
        24.verticalSpace,
      ],
    );
  }

  Widget _buildErrorIcon(BuildContext context) {
    return Container(
      width: 80.r,
      height: 80.r,
      decoration: BoxDecoration(
        color: Colors.red.withValues(alpha: 0.1),
        shape: BoxShape.circle,
      ),
      child: Icon(LucideIcons.circleAlert, size: 40.sp, color: Colors.red),
    );
  }

  Widget _buildTitle(BuildContext context) {
    return Text(
      AppStrings.errorOccurred,
      style: AppStyles.f20w600.copyWith(
        color: Theme.of(context).colorScheme.onSurface,
      ),
      textAlign: TextAlign.center,
    );
  }

  Widget _buildErrorMessage(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Text(
        message,
        style: AppStyles.f14w400.copyWith(
          color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.7),
        ),
        textAlign: TextAlign.center,
      ),
    );
  }

  Widget _buildButtons(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          height: 48.h,
          child: ElevatedButton(
            onPressed: () {
              context.read<TwoFactorAuthCubit>().retryDisableAfterError();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.onSurface,
              foregroundColor: Theme.of(context).colorScheme.surface,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8.r),
              ),
              elevation: 0,
            ),
            child: Text(
              AppStrings.tryAgain,
              style: AppStyles.f14w500.copyWith(
                color: Theme.of(context).colorScheme.surface,
              ),
            ),
          ),
        ),
        12.verticalSpace,
        SizedBox(
          width: double.infinity,
          height: 48.h,
          child: OutlinedButton(
            onPressed: () {
              context.read<TwoFactorAuthCubit>().cancelDisable2FA();
            },
            style: OutlinedButton.styleFrom(
              foregroundColor: Theme.of(context).colorScheme.onSurface,
              side: BorderSide(
                color: Theme.of(
                  context,
                ).colorScheme.onSurface.withValues(alpha: 0.3),
                width: 1.r,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8.r),
              ),
            ),
            child: Text(AppStrings.cancel, style: AppStyles.f14w500),
          ),
        ),
      ],
    );
  }
}
