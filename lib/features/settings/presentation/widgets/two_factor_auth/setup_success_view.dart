part of '../../pages/two_factor_auth_page.dart';

class _SetupSuccessView extends StatelessWidget {
  final TwoFactorMethod method;
  final String message;
  final List<String>? recoveryCodes;

  const _SetupSuccessView({
    required this.method,
    required this.message,
    this.recoveryCodes,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        32.verticalSpace,
        _buildSuccessIcon(context),
        24.verticalSpace,
        _buildTitle(context),
        16.verticalSpace,
        _buildDescription(context),
        if (recoveryCodes != null && recoveryCodes!.isNotEmpty) ...[
          32.verticalSpace,
          _buildRecoveryCodesSection(context),
        ],
        32.verticalSpace,
        _buildDoneButton(context),
        24.verticalSpace,
      ],
    );
  }

  Widget _buildSuccessIcon(BuildContext context) {
    return Container(
      width: 80.r,
      height: 80.r,
      decoration: BoxDecoration(
        color: Colors.green.withValues(alpha: 0.1),
        shape: BoxShape.circle,
      ),
      child: Icon(LucideIcons.shieldCheck, size: 40.sp, color: Colors.green),
    );
  }

  Widget _buildTitle(BuildContext context) {
    return Text(
      AppStrings.twoFactorEnabled,
      style: AppStyles.f20w600.copyWith(
        color: Theme.of(context).colorScheme.onSurface,
      ),
      textAlign: TextAlign.center,
    );
  }

  Widget _buildDescription(BuildContext context) {
    final description = method == TwoFactorMethod.email
        ? AppStrings.email2FAEnabledDescription
        : AppStrings.authenticator2FAEnabledDescription;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Text(
        description,
        style: AppStyles.f14w400.copyWith(
          color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.7),
        ),
        textAlign: TextAlign.center,
      ),
    );
  }

  Widget _buildRecoveryCodesSection(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20.r),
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
          Row(
            children: [
              Icon(
                LucideIcons.key,
                size: 20.sp,
                color: Theme.of(context).colorScheme.primary,
              ),
              12.horizontalSpace,
              Expanded(
                child: Text(
                  AppStrings.saveYourRecoveryCodes,
                  style: AppStyles.f16w600.copyWith(
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
              ),
            ],
          ),
          8.verticalSpace,
          Text(
            AppStrings.recoveryCodesDescription,
            style: AppStyles.f12w400.copyWith(
              color: Theme.of(
                context,
              ).colorScheme.onSurface.withValues(alpha: 0.6),
            ),
          ),
          16.verticalSpace,
          _buildCodesGrid(context),
          16.verticalSpace,
          _buildCopyButton(context),
        ],
      ),
    );
  }

  Widget _buildCodesGrid(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(12.r),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.03),
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Wrap(
        spacing: 12.w,
        runSpacing: 8.h,
        children: recoveryCodes!.map((code) {
          return Container(
            padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surface,
              borderRadius: BorderRadius.circular(4.r),
              border: Border.all(
                color: Theme.of(
                  context,
                ).colorScheme.onSurface.withValues(alpha: 0.1),
                width: 1.r,
              ),
            ),
            child: Text(
              code,
              style: AppStyles.f12w500.copyWith(
                color: Theme.of(context).colorScheme.onSurface,
                fontFamily: 'monospace',
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildCopyButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton.icon(
        onPressed: () {
          final codesText = recoveryCodes!.join('\n');
          Clipboard.setData(ClipboardData(text: codesText));
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(AppStrings.codesCopied),
              duration: const Duration(seconds: 2),
            ),
          );
        },
        icon: Icon(LucideIcons.copy, size: 16.sp),
        label: Text(AppStrings.copyAllCodes),
        style: OutlinedButton.styleFrom(
          foregroundColor: Theme.of(context).colorScheme.primary,
          side: BorderSide(
            color: Theme.of(context).colorScheme.primary,
            width: 1.r,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.r),
          ),
          padding: EdgeInsets.symmetric(vertical: 12.h),
        ),
      ),
    );
  }

  Widget _buildDoneButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 48.h,
      child: ElevatedButton(
        onPressed: () {
          Navigator.of(context).pop();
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
          AppStrings.done,
          style: AppStyles.f14w500.copyWith(
            color: Theme.of(context).colorScheme.surface,
          ),
        ),
      ),
    );
  }
}

class _ErrorView extends StatelessWidget {
  final TwoFactorMethod method;
  final String message;

  const _ErrorView({required this.method, required this.message});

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
        _buildRetryButton(context),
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

  Widget _buildRetryButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 48.h,
      child: ElevatedButton(
        onPressed: () {
          context.read<TwoFactorAuthCubit>().retryAfterError();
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
    );
  }
}
