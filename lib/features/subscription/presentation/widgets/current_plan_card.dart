import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_styles.dart';
import '../../domain/entities/subscription/subscription.dart';

class CurrentPlanCard extends StatelessWidget {
  final Subscription subscription;
  final String? priceFormatted;

  const CurrentPlanCard({
    super.key,
    required this.subscription,
    this.priceFormatted,
  });

  @override
  Widget build(BuildContext context) {
    final isYearlyPlan = subscription.plan.periodDays == 365;
    return Container(
      padding: EdgeInsets.all(24.r),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: AlignmentDirectional.topStart,
          end: AlignmentDirectional.bottomEnd,
          colors: [
            Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.05),
            Theme.of(context).colorScheme.surface,
          ],
        ),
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
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    subscription.planName,
                    style: AppStyles.f24w600.copyWith(
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Text(
                        priceFormatted ?? 'N/A',
                        style: AppStyles.f16w400.copyWith(
                          color: Theme.of(context).colorScheme.onSurface,
                        ),
                      ),
                      Text(
                        '/${isYearlyPlan ? AppStrings.year : AppStrings.month}',
                        style: AppStyles.f16w400.copyWith(
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              Container(
                width: 48.w,
                height: 48.w,
                decoration: BoxDecoration(
                  color: Theme.of(
                    context,
                  ).colorScheme.onSurface.withValues(alpha: 0.05),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  LucideIcons.shield,
                  color: Theme.of(context).colorScheme.onSurface,
                  size: 24.sp,
                ),
              ),
            ],
          ),
          SizedBox(height: 24.h),
          _buildFeatureRow(context, subscription.plan.description),
          SizedBox(height: 8.h),
          _buildFeatureRow(
            context,
            AppStrings.subscriptionPlanUpToDevices.replaceFirst(
              '{count}',
              subscription.plan.maxDevices.toString(),
            ),
          ),
          SizedBox(height: 16.h),
          Divider(color: Theme.of(context).colorScheme.outlineVariant),
          SizedBox(height: 16.h),
          Row(
            children: [
              Text(
                AppStrings.subscriptionNextBillingDate,
                style: AppStyles.f14w400.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
              Text(
                // Format date properly
                subscription.endsAt.toString().split(' ')[0],
                style: AppStyles.f14w400.copyWith(
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureRow(BuildContext context, String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          LucideIcons.check,
          size: 16.sp,
          color: Theme.of(context).colorScheme.onSurface,
        ),
        SizedBox(width: 8.w),
        Expanded(
          child: Text(
            text,
            style: AppStyles.f14w400.copyWith(
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
        ),
      ],
    );
  }
}
