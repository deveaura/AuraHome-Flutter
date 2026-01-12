import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_styles.dart';
import '../../../../shared/presentation/cubit/session/session_cubit.dart';

import '../../domain/entities/subscription/subscription.dart';
import '../cubit/subscription_cubit.dart';

class ManageSubscriptionCard extends StatelessWidget {
  final Subscription subscription;

  const ManageSubscriptionCard({super.key, required this.subscription});

  @override
  Widget build(BuildContext context) {
    final String daysRemainingSubtitle;
    if (subscription.daysRemaining == 0) {
      daysRemainingSubtitle = AppStrings.subscriptionExpiresToday;
    } else {
      daysRemainingSubtitle =
          '${subscription.daysRemaining} ${AppStrings.daysRemaining}';
    }
    final isYearlySubscription = subscription.plan.periodDays == 365;
    return Column(
      children: [
        _buildOptionCard(
          context,
          icon: LucideIcons.calendar,
          title: AppStrings.subscriptionPeriod,
          subtitle: daysRemainingSubtitle,
          trailingBadge: isYearlySubscription
              ? AppStrings.yearly
              : AppStrings.monthly,
        ),
        SizedBox(height: 12.h),
        _buildOptionCard(
          context,
          icon: LucideIcons.circleX,
          title: AppStrings.cancelSubscriptionTitle,
          subtitle: AppStrings.cancelSubscriptionSubtitle,
          trailingIcon: LucideIcons.chevronRight,
          iconColor: Colors.orange,
          onTap: () => _showCancelSubscriptionDialog(context),
        ),
      ],
    );
  }

  Widget _buildOptionCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    VoidCallback? onTap,
    IconData? trailingIcon,
    String? trailingBadge,
    Color? iconColor,
  }) {
    return Material(
      color: Theme.of(context).colorScheme.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.r),
        side: BorderSide(
          color: Theme.of(context).colorScheme.outlineVariant,
          width: 1.w,
        ),
      ),
      clipBehavior: Clip.hardEdge,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.all(16.r),
          child: Row(
            children: [
              Container(
                width: 40.w,
                height: 40.w,
                decoration: BoxDecoration(
                  color: (iconColor ?? Theme.of(context).colorScheme.onSurface)
                      .withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: Icon(
                  icon,
                  color: iconColor ?? Theme.of(context).colorScheme.onSurface,
                  size: 20.sp,
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: AppStyles.f16w600.copyWith(
                        color: Theme.of(context).colorScheme.onSurface,
                      ),
                    ),
                    Text(
                      subtitle,
                      style: AppStyles.f14w400.copyWith(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              if (trailingIcon != null)
                Icon(
                  trailingIcon,
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                  size: 20.sp,
                ),
              if (trailingBadge != null)
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                  decoration: BoxDecoration(
                    color: Theme.of(
                      context,
                    ).colorScheme.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(6.r),
                    border: Border.all(
                      color: Theme.of(context).colorScheme.outlineVariant,
                      width: 1.w,
                    ),
                  ),
                  child: Text(
                    trailingBadge,
                    style: AppStyles.f12w500.copyWith(
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  void _showCancelSubscriptionDialog(BuildContext context) {
    final isDarkMode = Theme.brightnessOf(context) == Brightness.dark;
    final passwordController = TextEditingController();
    final isLoadingNotifier = ValueNotifier<bool>(false);
    final canSubmitNotifier = ValueNotifier<bool>(false);

    // Capture cubits before showing dialog to avoid accessing deactivated context
    final sessionCubit = context.read<SessionCubit>();
    final subscriptionCubit = context.read<SubscriptionCubit>();

    // Listen to password changes to enable/disable submit button
    passwordController.addListener(() {
      canSubmitNotifier.value =
          passwordController.text.isNotEmpty && !isLoadingNotifier.value;
    });

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => BlocProvider.value(
        value: subscriptionCubit,
        child: BlocListener<SubscriptionCubit, SubscriptionState>(
          listener: (listenerContext, state) {
            if (isLoadingNotifier.value) {
              state.maybeWhen(
                loaded: (_, _, currentSubscription, _) {
                  // If there's no current subscription, cancellation was successful
                  if (currentSubscription == null) {
                    // Update session to reflect no active subscription
                    sessionCubit.updateSubscriptionStatus(false);
                    if (dialogContext.canPop()) dialogContext.pop();
                  }
                },
                error: (_) {
                  if (dialogContext.mounted) {
                    isLoadingNotifier.value = false;
                    canSubmitNotifier.value =
                        passwordController.text.isNotEmpty;
                  }
                },
                orElse: () {},
              );
            }
          },
          child: AlertDialog(
            title: Text(
              AppStrings.cancelSubscriptionTitle,
              style: AppStyles.f18w600.copyWith(
                color: Theme.of(dialogContext).colorScheme.onSurface,
              ),
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  AppStrings.cancelSubscriptionConfirmMessage,
                  style: AppStyles.f14w400.copyWith(
                    color: Theme.of(
                      dialogContext,
                    ).colorScheme.onSurface.withValues(alpha: 0.7),
                  ),
                ),
                SizedBox(height: 16.h),
                ValueListenableBuilder<bool>(
                  valueListenable: isLoadingNotifier,
                  builder: (context, isLoading, _) => TextField(
                    controller: passwordController,
                    obscureText: true,
                    enabled: !isLoading,
                    style: AppStyles.f14w400.copyWith(
                      color: Theme.of(dialogContext).colorScheme.onSurface,
                    ),
                    cursorColor: (isDarkMode)
                        ? Theme.of(dialogContext).colorScheme.secondary
                        : null,
                    decoration: InputDecoration(
                      labelText: AppStrings.password,
                      floatingLabelStyle: AppStyles.f14w400.copyWith(
                        color: (isDarkMode)
                            ? Theme.of(dialogContext).colorScheme.secondary
                            : Theme.of(dialogContext).colorScheme.primary,
                      ),
                      focusColor: Theme.of(dialogContext).colorScheme.secondary,
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: Theme.of(dialogContext).colorScheme.secondary,
                          width: 1.5.w,
                        ),
                      ),
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
              ],
            ),
            actions: [
              ValueListenableBuilder<bool>(
                valueListenable: isLoadingNotifier,
                builder: (context, isLoading, _) => TextButton(
                  onPressed: isLoading
                      ? null
                      : () => Navigator.pop(dialogContext),
                  style: TextButton.styleFrom(
                    shape: StadiumBorder(),
                    backgroundColor: Theme.of(
                      dialogContext,
                    ).colorScheme.primary.withValues(alpha: 0.4),
                    foregroundColor: Theme.of(
                      dialogContext,
                    ).colorScheme.secondary,
                  ),
                  child: const Text(AppStrings.cancel),
                ),
              ),
              ValueListenableBuilder<bool>(
                valueListenable: isLoadingNotifier,
                builder: (context, isLoading, _) =>
                    ValueListenableBuilder<bool>(
                      valueListenable: canSubmitNotifier,
                      builder: (context, canSubmit, _) => TextButton(
                        onPressed: canSubmit && !isLoading
                            ? () async {
                                isLoadingNotifier.value = true;
                                canSubmitNotifier.value = false;
                                await subscriptionCubit
                                    .cancelActiveSubscription(
                                      passwordController.text,
                                    );
                              }
                            : null,
                        style: TextButton.styleFrom(
                          shape: StadiumBorder(),
                          backgroundColor: Theme.of(
                            dialogContext,
                          ).colorScheme.primary.withValues(alpha: 0.4),
                          foregroundColor: Theme.of(
                            dialogContext,
                          ).colorScheme.secondary,
                        ),
                        child: isLoading
                            ? SizedBox(
                                height: 20.h,
                                width: 20.w,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2.w,
                                  color: Theme.of(
                                    dialogContext,
                                  ).colorScheme.secondary,
                                ),
                              )
                            : const Text(AppStrings.confirm),
                      ),
                    ),
              ),
            ],
          ),
        ),
      ),
    ).then((_) {
      // Dispose after the dialog animation completes
      WidgetsBinding.instance.addPostFrameCallback((_) {
        isLoadingNotifier.dispose();
        canSubmitNotifier.dispose();
        passwordController.dispose();
      });
    });
  }
}
