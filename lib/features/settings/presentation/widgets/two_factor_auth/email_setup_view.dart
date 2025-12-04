part of '../../pages/two_factor_auth_page.dart';

class _EmailSetupView extends StatelessWidget {
  final String email;

  const _EmailSetupView({required this.email});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildSuccessIcon(context),
        24.verticalSpace,
        _buildHeader(context),
        24.verticalSpace,
        _buildHowItWorksCard(context),
        24.verticalSpace,
        _buildImportantWarning(context),
        24.verticalSpace,
        _buildEnableButton(context),
      ],
    );
  }

  Widget _buildSuccessIcon(BuildContext context) {
    return Container(
      width: 80.r,
      height: 80.r,
      decoration: BoxDecoration(
        color: const Color(0xFF00C950).withValues(alpha: 0.1),
        shape: BoxShape.circle,
      ),
      child: Center(
        child: Icon(
          LucideIcons.mail,
          size: 40.sp,
          color: const Color(0xFF00C950),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Column(
      children: [
        Text(
          AppStrings.email2FAReady,
          style: AppStyles.f20w600.copyWith(
            color: Theme.of(context).colorScheme.onSurface,
          ),
          textAlign: TextAlign.center,
        ),
        8.verticalSpace,
        Text(
          AppStrings.email2FAReadyDescription,
          style: AppStyles.f16w400.copyWith(
            color: Theme.of(
              context,
            ).colorScheme.onSurface.withValues(alpha: 0.5),
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildHowItWorksCard(BuildContext context) {
    return Container(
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
          _buildEmailVerifiedRow(context),
          16.verticalSpace,
          Divider(
            color: Theme.of(
              context,
            ).colorScheme.onSurface.withValues(alpha: 0.1),
            height: 1.h,
          ),
          16.verticalSpace,
          _buildHowItWorksSection(context),
        ],
      ),
    );
  }

  Widget _buildEmailVerifiedRow(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 40.r,
          height: 40.r,
          decoration: BoxDecoration(
            color: Theme.of(
              context,
            ).colorScheme.onSurface.withValues(alpha: 0.1),
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Icon(
              LucideIcons.check,
              size: 20.sp,
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
        ),
        12.horizontalSpace,
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppStrings.emailAddressVerified,
              style: AppStyles.f16w600.copyWith(
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
            4.verticalSpace,
            Text(
              email,
              style: AppStyles.f12w400.copyWith(
                color: Theme.of(
                  context,
                ).colorScheme.onSurface.withValues(alpha: 0.5),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildHowItWorksSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppStrings.howItWorks,
          style: AppStyles.f16w600.copyWith(
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
        12.verticalSpace,
        _HowItWorksStep(number: '1', text: AppStrings.howItWorksStep1),
        12.verticalSpace,
        _HowItWorksStep(number: '2', text: AppStrings.howItWorksStep2),
        12.verticalSpace,
        _HowItWorksStep(number: '3', text: AppStrings.howItWorksStep3),
      ],
    );
  }

  Widget _buildImportantWarning(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: const Color(0xFFFF6900).withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(
          color: const Color(0xFFFF6900).withValues(alpha: 0.2),
          width: 1.r,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            LucideIcons.triangleAlert,
            size: 20.sp,
            color: const Color(0xFFF54900),
          ),
          12.horizontalSpace,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppStrings.important,
                  style: AppStyles.f16w600.copyWith(
                    color: const Color(0xFFF54900),
                  ),
                ),
                4.verticalSpace,
                Text(
                  AppStrings.email2FAImportantNote.replaceAll('{email}', email),
                  style: AppStyles.f12w400.copyWith(
                    color: const Color(0xFFF54900).withValues(alpha: 0.9),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEnableButton(BuildContext context) {
    return BlocBuilder<TwoFactorAuthCubit, TwoFactorAuthState>(
      builder: (context, state) {
        final isLoading = state.maybeWhen(
          enablingEmail2FA: (_) => true,
          orElse: () => false,
        );
        return SizedBox(
          width: double.infinity,
          height: 48.h,
          child: ElevatedButton(
            onPressed: isLoading
                ? null
                : () => context.read<TwoFactorAuthCubit>().enableEmail2FA(),
            style: ElevatedButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.primary,
              foregroundColor: Theme.of(context).colorScheme.onPrimary,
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
                      color: Theme.of(context).colorScheme.onPrimary,
                    ),
                  )
                : Text(
                    AppStrings.enableEmail2FA,
                    style: AppStyles.f14w500.copyWith(
                      color: Theme.of(context).colorScheme.onPrimary,
                    ),
                  ),
          ),
        );
      },
    );
  }
}

class _HowItWorksStep extends StatelessWidget {
  final String number;
  final String text;

  const _HowItWorksStep({required this.number, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 24.r,
          height: 24.r,
          decoration: BoxDecoration(
            color: Theme.of(
              context,
            ).colorScheme.onSurface.withValues(alpha: 0.1),
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Text(
              number,
              style: AppStyles.f14w400.copyWith(
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
          ),
        ),
        12.horizontalSpace,
        Expanded(
          child: Padding(
            padding: EdgeInsets.only(top: 2.h),
            child: Text(
              text,
              style: AppStyles.f12w400.copyWith(
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
