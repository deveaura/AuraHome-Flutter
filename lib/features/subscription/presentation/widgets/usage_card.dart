import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_styles.dart';
import '../../domain/entities/device_limit/device_limit.dart';
import '../../domain/entities/subscription/subscription.dart';

class UsageCard extends StatelessWidget {
  final Subscription subscription;
  final DeviceLimit deviceLimit;

  const UsageCard({
    super.key,
    required this.subscription,
    required this.deviceLimit,
  });

  @override
  Widget build(BuildContext context) {
    final int currentDevices =
        subscription.plan.maxDevices - deviceLimit.remainingSlots;
    return Container(
      padding: EdgeInsets.all(24.r),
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
                AppStrings.activeDevices,
                style: AppStyles.f14w400.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
              RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: '$currentDevices',
                      style: AppStyles.f14w400.copyWith(
                        color: Theme.of(context).colorScheme.onSurface,
                      ),
                    ),
                    TextSpan(
                      text: '/${subscription.plan.maxDevices}',
                      style: AppStyles.f14w400.copyWith(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 8.h),
          LinearProgressIndicator(
            value: currentDevices / subscription.plan.maxDevices,
            backgroundColor: Theme.of(
              context,
            ).colorScheme.surfaceContainerHighest,
            valueColor: AlwaysStoppedAnimation<Color>(
              Theme.of(context).colorScheme.secondary,
            ),
            borderRadius: BorderRadius.circular(4.r),
            minHeight: 8.h,
          ),
        ],
      ),
    );
  }
}
