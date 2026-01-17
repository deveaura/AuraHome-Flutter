part of '../pages/settings_page.dart';

class _LogoutDialog extends StatelessWidget {
  static Future<void> show(BuildContext context) async {
    return showDialog(
      context: context,
      barrierDismissible: true,
      builder: (_) => BlocProvider.value(
        value: context.read<SessionCubit>(),
        child: const _LogoutDialog._(),
      ),
    );
  }

  const _LogoutDialog._();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
      backgroundColor: Theme.of(context).colorScheme.surface,
      child: BlocListener<SessionCubit, SessionState>(
        listener: (context, state) {
          state.maybeWhen(
            unauthenticated: () {
              // Close the dialog if still open
              context.pop();

              context.goNamed(AppRoutes.login);
            },
            failure: (message) {
              AppToast.show(
                context: context,
                type: AppToastType.error,
                description: message,
              );
            },
            orElse: () {},
          );
        },
        child: Container(
          constraints: BoxConstraints(maxWidth: 400.w),
          padding: EdgeInsets.all(24.r),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Icon
              Container(
                padding: EdgeInsets.all(16.r),
                decoration: BoxDecoration(
                  color: Colors.red.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(LucideIcons.logOut, size: 32.r, color: Colors.red),
              ),
              SizedBox(height: 20.h),

              // Title
              Text(
                AppStrings.signOut,
                style: AppStyles.f20w600.copyWith(color: colorScheme.onSurface),
              ),
              SizedBox(height: 8.h),

              // Description
              Text(
                AppStrings.chooseHowYouWantToSignOut,
                style: AppStyles.f14w400.copyWith(
                  color: colorScheme.onSurface.withValues(alpha: 0.6),
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 24.h),

              // Logout Options
              _LogoutOption(
                icon: LucideIcons.smartphone,
                title: AppStrings.signOutFromThisDevice,
                description: AppStrings.youWillRemainSignedInOnOtherDevices,
                onTap: () async {
                  LoadingDialog.show(context);

                  await context.read<SessionCubit>().logout(
                    type: LogoutType.currentDevice,
                  );
                  if (context.mounted) context.pop(); // Close loading dialog
                },
              ),
              SizedBox(height: 12.h),
              _LogoutOption(
                icon: LucideIcons.laptopMinimal,
                title: AppStrings.signOutFromOtherDevices,
                description: AppStrings.youWillRemainSignedInOnThisDevice,
                onTap: () async {
                  LoadingDialog.show(context);

                  await context.read<SessionCubit>().logout(
                    type: LogoutType.allOtherDevices,
                  );

                  if (context.mounted) context.pop(); // Close loading dialog
                },
              ),
              SizedBox(height: 12.h),
              _LogoutOption(
                icon: LucideIcons.power,
                title: AppStrings.signOutFromAllDevices,
                description: AppStrings.youWillBeSignedOutEverywhere,
                isDestructive: true,
                onTap: () async {
                  LoadingDialog.show(context);

                  await context.read<SessionCubit>().logout(
                    type: LogoutType.allDevices,
                  );

                  if (context.mounted) context.pop(); // Close loading dialog
                },
              ),
              SizedBox(height: 20.h),

              // Cancel Button
              SizedBox(
                width: double.infinity,
                child: TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.symmetric(vertical: 12.h),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                  ),
                  child: Text(
                    AppStrings.cancel,
                    style: AppStyles.f14w500.copyWith(
                      color: colorScheme.onSurface.withValues(alpha: 0.7),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LogoutOption extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final bool isDestructive;
  final VoidCallback onTap;

  const _LogoutOption({
    required this.icon,
    required this.title,
    required this.description,
    this.isDestructive = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final iconColor = isDestructive ? Colors.red : colorScheme.secondary;
    final backgroundColor = isDestructive
        ? Colors.red.withValues(alpha: 0.1)
        : colorScheme.primary.withValues(alpha: 0.05);

    return Material(
      color: backgroundColor,
      borderRadius: BorderRadius.circular(12.r),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12.r),
        child: Container(
          padding: EdgeInsets.all(16.r),
          child: Row(
            children: [
              Container(
                padding: EdgeInsets.all(10.r),
                decoration: BoxDecoration(
                  color: iconColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Icon(icon, size: 20.r, color: iconColor),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: AppStyles.f14w500.copyWith(
                        color: colorScheme.onSurface,
                      ),
                    ),
                    SizedBox(height: 2.h),
                    Text(
                      description,
                      style: AppStyles.f12w400.copyWith(
                        color: colorScheme.onSurface.withValues(alpha: 0.6),
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                (context.locale == AppLocals.arabicLocal)
                    ? LucideIcons.chevronLeft
                    : LucideIcons.chevronRight,
                size: 20.r,
                color: colorScheme.onSurface.withValues(alpha: 0.3),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
