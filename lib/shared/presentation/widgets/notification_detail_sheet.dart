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
    // Determine icon, color, and alert config based on notification type
    IconData icon;
    Color backgroundColor;
    AlertTypeConfig? alertConfig;
    String? severity;
    Color? severityColor;

    switch (notification.type) {
      case NotificationType.device:
        final deviceData = notification.data;
        if (deviceData is DeviceData) {
          final deviceType = DeviceType.fromString(deviceData.deviceType);
          icon = deviceType?.icon ?? LucideIcons.bell;
          backgroundColor = deviceType?.color ?? const Color(0xFFE5E5E5);
          alertConfig = getAlertTypeConfig(deviceData.alertType);
          severity = getSeverityLevel(
            deviceData.alertType,
            deviceData.value,
            deviceData.threshold,
          );
          severityColor = getSeverityColor(severity);
        } else {
          icon = LucideIcons.bell;
          backgroundColor = const Color(0xFFE5E5E5);
        }
        break;
      case NotificationType.subscription:
        icon = LucideIcons.creditCard;
        backgroundColor = const Color(0xFFFF9800);
        alertConfig = AlertTypeConfig(
          label: AppStrings.subscription,
          icon: LucideIcons.creditCard,
          color: const Color(0xFFFF9800),
        );
        break;
      case NotificationType.system:
        icon = LucideIcons.info;
        backgroundColor = const Color(0xFF2196F3);
        alertConfig = AlertTypeConfig(
          label: AppStrings.systemNotification,
          icon: LucideIcons.info,
          color: const Color(0xFF2196F3),
        );
        break;
    }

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
                          if (alertConfig != null)
                            Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 12.w,
                                vertical: 6.h,
                              ),
                              decoration: BoxDecoration(
                                color: alertConfig.color.withValues(
                                  alpha: 0.15,
                                ),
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
                          if (severity != null && severityColor != null) ...[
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
                  child: Column(children: _buildDetailsRows(notification)),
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

  List<Widget> _buildDetailsRows(AppNotification notification) {
    final rows = <Widget>[];

    // Device notification details
    if (notification.type == NotificationType.device) {
      final deviceData = notification.data;
      if (deviceData is DeviceData) {
        final formattedValue = formatNotificationValue(
          deviceData.value,
          deviceData.alertType,
          deviceData.threshold,
        );
        rows.add(
          _DetailRow(
            icon: Icons.analytics_outlined,
            label: AppStrings.notificationDetailValue,
            value: formattedValue,
          ),
        );

        if (deviceData.threshold != null && deviceData.threshold!.isNotEmpty) {
          rows.add(SizedBox(height: 12.h));
          rows.add(
            _DetailRow(
              icon: Icons.trending_up_rounded,
              label: AppStrings.notificationDetailThreshold,
              value: deviceData.threshold!,
            ),
          );
        }
      }
    }
    // Subscription notification details
    else if (notification.type == NotificationType.subscription) {
      final subData = notification.data;
      if (subData is SubscriptionData) {
        rows.add(
          _DetailRow(
            icon: Icons.badge_outlined,
            label: 'Plan',
            value: subData.planName,
          ),
        );
        rows.add(SizedBox(height: 12.h));
        rows.add(
          _DetailRow(
            icon: Icons.event_outlined,
            label: 'Expires At',
            value: subData.expiresAt,
          ),
        );
        if (subData.daysRemaining != null) {
          rows.add(SizedBox(height: 12.h));
          rows.add(
            _DetailRow(
              icon: Icons.timer_outlined,
              label: 'Days Remaining',
              value: subData.daysRemaining!,
            ),
          );
        }
      }
    }

    // Add separator for device/subscription notifications
    if (notification.type == NotificationType.device ||
        notification.type == NotificationType.subscription) {
      rows.add(SizedBox(height: 12.h));
    }

    // Timestamp row (for all notifications)
    rows.add(
      _DetailRow(
        icon: Icons.access_time_rounded,
        label: AppStrings.notificationDetailTime,
        value: _formatDetailedTimestamp(notification.timestamp),
      ),
    );

    return rows;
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
