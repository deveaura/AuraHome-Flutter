import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_styles.dart';
import '../../domain/entities/subscription_plan/subscription_plan.dart';

class PlanCard extends StatelessWidget {
  final SubscriptionPlan plan;
  final bool isCurrentPlan;
  final ScrollController? scrollController;

  const PlanCard({
    super.key,
    required this.plan,
    this.isCurrentPlan = false,
    this.scrollController,
  });

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.brightnessOf(context) == Brightness.dark;
    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: Theme.of(context).colorScheme.outlineVariant,
          width: 1.w,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                plan.name,
                style: AppStyles.f16w600.copyWith(
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
              Skeleton.leaf(
                child: TextButton(
                  onPressed: isCurrentPlan
                      ? null
                      : () {
                          scrollController?.animateTo(
                            scrollController!.position.maxScrollExtent,
                            duration: const Duration(milliseconds: 500),
                            curve: Curves.easeInOut,
                          );
                        },
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.symmetric(
                      horizontal: 12.w,
                      vertical: 4.h,
                    ),
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    backgroundColor: isCurrentPlan
                        ? Theme.of(
                            context,
                          ).colorScheme.secondary.withValues(alpha: 0.2)
                        : (isDarkMode)
                        ? Theme.of(
                            context,
                          ).colorScheme.secondary.withValues(alpha: 0.1)
                        : Theme.of(
                            context,
                          ).colorScheme.primary.withValues(alpha: 0.1),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(6.r),
                    ),
                  ),
                  child: Text(
                    isCurrentPlan
                        ? AppStrings.subscriptionPlanCurrent
                        : AppStrings.subscriptionPlanSubscribe,
                    style: AppStyles.f14w500.copyWith(
                      color: isCurrentPlan
                          ? (isDarkMode)
                                ? Theme.of(context).colorScheme.secondary
                                : Theme.of(context).colorScheme.primary
                          : Theme.of(context).colorScheme.onSurface,
                    ),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 4.h),
          Text(
            plan.description,
            style: AppStyles.f14w400.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
          SizedBox(height: 12.h),
          Skeleton.unite(
            child: Row(
              children: [
                Text(
                  plan.priceFormatted,
                  style: AppStyles.f16w400.copyWith(
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
                Text(
                  '/${plan.periodDays == 365 ? AppStrings.subscriptionPlanYear : AppStrings.subscriptionPlanMonth}',
                  style: AppStyles.f14w400.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
                SizedBox(width: 8.w),
                Text(
                  AppStrings.subscriptionPlanUpToDevices.replaceFirst(
                    '{count}',
                    plan.maxDevices.toString(),
                  ),
                  style: AppStyles.f14w400.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
