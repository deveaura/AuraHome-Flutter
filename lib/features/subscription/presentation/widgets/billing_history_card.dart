import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_styles.dart';
import '../../domain/entities/subscription/subscription.dart';

class BillingHistoryCard extends StatelessWidget {
  final Subscription subscription;

  const BillingHistoryCard({super.key, required this.subscription});

  @override
  Widget build(BuildContext context) {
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
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        subscription.planName,
                        style: AppStyles.f16w600.copyWith(
                          color: Theme.of(context).colorScheme.onSurface,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    'Purchased on ${subscription.createdAt.toString().split(' ')[0]}',
                    style: AppStyles.f14w400.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
              Text(
                subscription.pricePaidFormatted,
                style: AppStyles.f16w400.copyWith(
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
            ],
          ),
          SizedBox(height: 12.h),
          Divider(color: Theme.of(context).colorScheme.outlineVariant),
          SizedBox(height: 12.h),
          _buildDetailRow(
            context,
            AppStrings.subscriptionMaxDevices,
            '${subscription.plan.maxDevices} ${AppStrings.devices}',
          ),
          SizedBox(height: 8.h),
          _buildDetailRow(
            context,
            AppStrings.subscriptionPaymentMethod,
            subscription.paymentMethod,
          ),
          SizedBox(height: 8.h),
          _buildDetailRow(
            context,
            AppStrings.subscriptionPeriod,
            '${subscription.startsAt.toString().split(' ')[0]}\n${subscription.endsAt.toString().split(' ')[0]}',
            isMultiLine: true,
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(
    BuildContext context,
    String label,
    String value, {
    bool isMultiLine = false,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: isMultiLine
          ? CrossAxisAlignment.start
          : CrossAxisAlignment.center,
      children: [
        Text(
          label,
          style: AppStyles.f14w400.copyWith(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
        Text(
          value,
          textAlign: TextAlign.right,
          style: AppStyles.f14w400.copyWith(
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
      ],
    );
  }
}
