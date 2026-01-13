import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../core/theme/app_styles.dart';
import '../../../../core/utilities/timeago_formatter.dart';
import '../../../../shared/domain/values/device_type.dart' as device_type;
import '../../../../shared/presentation/widgets/notification_detail_sheet.dart';
import '../../../notifications/notifications.dart';

/// Widget for displaying a compact notification item in the recent events list
class RecentEventItem extends StatelessWidget {
  const RecentEventItem({super.key, required this.notification});

  final AppNotification notification;

  @override
  Widget build(BuildContext context) {
    // Extract device type from notification data if it's a device notification
    device_type.DeviceType? deviceType;
    if (notification.type == NotificationType.device &&
        notification.data != null) {
      final data = notification.data;
      if (data is DeviceData) {
        deviceType = device_type.DeviceType.fromString(data.deviceType);
      }
    }

    final timeAgo = formatTimeAgo(notification.timestamp);
    final icon = deviceType?.icon ?? LucideIcons.bell;
    final backgroundColor = deviceType?.color ?? const Color(0xFFE5E5E5);

    return InkWell(
      onTap: () {
        // Show bottom sheet with full notification details
        showModalBottomSheet(
          context: context,
          isScrollControlled: true,
          backgroundColor: Colors.transparent,
          builder: (context) =>
              NotificationDetailSheet(notification: notification),
        );
      },
      child: Container(
        padding: EdgeInsets.all(12.w),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          border: Border.all(
            color: Theme.of(
              context,
            ).colorScheme.onSurface.withValues(alpha: 0.1),
            width: 0.8.r,
          ),
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Row(
          children: [
            // Icon container
            Skeleton.leaf(
              child: Container(
                width: 40.r,
                height: 40.r,
                decoration: BoxDecoration(
                  color: backgroundColor.withValues(alpha: 0.5),
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Center(
                  child: Icon(
                    icon,
                    size: 20.r,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
              ),
            ),
            SizedBox(width: 12.w),
            // Content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    notification.title,
                    style: AppStyles.f14w500.copyWith(
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 2.h),
                  Text(
                    notification.body,
                    style: AppStyles.f12w400.copyWith(
                      color: Theme.of(
                        context,
                      ).colorScheme.onSurface.withValues(alpha: 0.6),
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            SizedBox(width: 8.w),
            // Time ago
            Text(
              timeAgo,
              style: AppStyles.f12w400.copyWith(
                color: Theme.of(
                  context,
                ).colorScheme.onSurface.withValues(alpha: 0.5),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
