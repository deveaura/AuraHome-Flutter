import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart' hide DeviceType;
import 'package:intl/intl.dart' as intl;
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_styles.dart';
import '../../../core/utilities/notification_formatter.dart';
import '../../domain/values/device_type.dart';
import '../../../features/notifications/domain/entities/app_notification.dart';

/// Beautiful bottom sheet showing notification details
class NotificationDetailSheet extends StatelessWidget {
  const NotificationDetailSheet({required this.notification, super.key});

  final AppNotification notification;

  @override
  Widget build(BuildContext context) {
    final deviceType = DeviceType.fromString(notification.data.deviceType);
    final icon = deviceType?.icon ?? LucideIcons.bell;
    final backgroundColor = deviceType?.color ?? const Color(0xFFE5E5E5);
    final alertConfig = getAlertTypeConfig(notification.data.alertType);
    final formattedValue = formatNotificationValue(
      notification.data.value,
      notification.data.alertType,
      notification.data.threshold,
    );
    final severity = getSeverityLevel(
      notification.data.alertType,
      notification.data.value,
      notification.data.threshold,
    );
    final severityColor = getSeverityColor(severity);

    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Handle bar
          Container(
            margin: EdgeInsets.only(top: 12.h, bottom: 8.h),
            width: 40.w,
            height: 4.h,
            decoration: BoxDecoration(
              color: Theme.of(
                context,
              ).colorScheme.onSurface.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(2.r),
            ),
          ),

          // Content
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header with icon and severity badge
                Row(
                  children: [
                    // Device icon
                    Container(
                      width: 64.r,
                      height: 64.r,
                      decoration: BoxDecoration(
                        color: backgroundColor.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(16.r),
                      ),
                      child: Icon(icon, size: 32.r, color: backgroundColor),
                    ),
                    SizedBox(width: 16.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Alert type badge
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 12.w,
                              vertical: 6.h,
                            ),
                            decoration: BoxDecoration(
                              color: alertConfig.color.withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(8.r),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  alertConfig.icon,
                                  size: 16.r,
                                  color: alertConfig.color,
                                ),
                                SizedBox(width: 6.w),
                                Text(
                                  alertConfig.label,
                                  style: AppStyles.f12w500.copyWith(
                                    color: alertConfig.color,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 8.h),
                          // Severity indicator
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 10.w,
                              vertical: 4.h,
                            ),
                            decoration: BoxDecoration(
                              color: severityColor.withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(6.r),
                              border: Border.all(
                                color: severityColor.withValues(alpha: 0.3),
                                width: 1,
                              ),
                            ),
                            child: Text(
                              severity,
                              style: AppStyles.f11w700.copyWith(
                                color: severityColor,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 24.h),

                // Title
                Text(
                  notification.title,
                  style: AppStyles.f18w700.copyWith(
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),

                SizedBox(height: 8.h),

                // Body
                Text(
                  notification.body,
                  style: AppStyles.f14w400.copyWith(
                    color: Theme.of(
                      context,
                    ).colorScheme.onSurface.withValues(alpha: 0.7),
                  ),
                ),

                SizedBox(height: 24.h),

                // Details section
                Container(
                  padding: EdgeInsets.all(16.r),
                  decoration: BoxDecoration(
                    color: Theme.of(
                      context,
                    ).colorScheme.onSurface.withValues(alpha: 0.05),
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Column(
                    children: [
                      // Value row
                      _DetailRow(
                        icon: Icons.analytics_outlined,
                        label: AppStrings.notificationDetailValue,
                        value: formattedValue,
                      ),

                      // Threshold row (if exists)
                      if (notification.data.threshold != null &&
                          notification.data.threshold!.isNotEmpty) ...[
                        SizedBox(height: 12.h),
                        _DetailRow(
                          icon: Icons.trending_up_rounded,
                          label: AppStrings.notificationDetailThreshold,
                          value: notification.data.threshold!,
                        ),
                      ],

                      SizedBox(height: 12.h),

                      // Timestamp row
                      _DetailRow(
                        icon: Icons.access_time_rounded,
                        label: AppStrings.notificationDetailTime,
                        value: _formatDetailedTimestamp(notification.timestamp),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 24.h),

                // Close button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Theme.of(context).colorScheme.primary,
                      foregroundColor: Colors.white,
                      padding: EdgeInsets.symmetric(vertical: 16.h),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      elevation: 0,
                    ),
                    child: Text(
                      AppStrings.notificationDetailClose,
                      style: AppStyles.f16w600,
                    ),
                  ),
                ),

                SizedBox(height: 8.h),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _formatDetailedTimestamp(DateTime timestamp) {
    final now = DateTime.now();
    final difference = now.difference(timestamp);

    if (difference.inDays == 0) {
      // Today - show time
      return intl.DateFormat('hh:mm a', 'en').format(timestamp);
    } else if (difference.inDays == 1) {
      // Yesterday
      return '${AppStrings.yesterday} ${intl.DateFormat('hh:mm a', 'en').format(timestamp)}';
    } else if (difference.inDays < 7) {
      // This week
      return intl.DateFormat('EEEE hh:mm a', 'en').format(timestamp);
    } else {
      // Older
      return intl.DateFormat('dd/MM/yyyy hh:mm a', 'en').format(timestamp);
    }
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          icon,
          size: 20.r,
          color: Theme.of(context).colorScheme.secondary.withValues(alpha: 0.7),
        ),
        SizedBox(width: 12.w),
        Text(
          label,
          style: AppStyles.f13w400.copyWith(
            color: Theme.of(
              context,
            ).colorScheme.onSurface.withValues(alpha: 0.5),
          ),
        ),
        const Spacer(),
        Text(
          value,
          style: AppStyles.f14w700.copyWith(
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
      ],
    );
  }
}
