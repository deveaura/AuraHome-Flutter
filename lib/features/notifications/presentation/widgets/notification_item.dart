part of '../pages/notifications_page.dart';

class _NotificationItem extends StatelessWidget {
  const _NotificationItem({required this.notification});

  final AppNotification notification;

  @override
  Widget build(BuildContext context) {
    // Determine icon and color based on notification type and data
    IconData icon;
    Color backgroundColor;

    switch (notification.type) {
      case NotificationType.device:
        final deviceData = notification.data;
        if (deviceData is DeviceData) {
          final deviceType = DeviceType.fromString(deviceData.deviceType);
          icon = deviceType?.icon ?? LucideIcons.bell;
          backgroundColor = deviceType?.color ?? const Color(0xFFE5E5E5);
        } else {
          icon = LucideIcons.bell;
          backgroundColor = const Color(0xFFE5E5E5);
        }
        break;
      case NotificationType.subscription:
        icon = LucideIcons.creditCard;
        backgroundColor = const Color(0xFFFF9800);
        break;
      case NotificationType.system:
        icon = LucideIcons.info;
        backgroundColor = const Color(0xFF2196F3);
        break;
    }

    final timeAgo = formatTimeAgo(notification.timestamp);

    return InkWell(
      onTap: () {
        // Mark as read if unread
        if (!notification.read) {
          context.read<NotificationsCubit>().markAsRead(notification.id);
        }

        // Show bottom sheet with details
        showModalBottomSheet(
          context: context,
          isScrollControlled: true,
          backgroundColor: Colors.transparent,
          builder: (context) =>
              NotificationDetailSheet(notification: notification),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: Theme.of(
                context,
              ).colorScheme.onSurface.withValues(alpha: 0.1),
              width: 0.8.r,
            ),
          ),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Icon container
              Container(
                width: 48.r,
                height: 48.r,
                decoration: BoxDecoration(
                  color: backgroundColor.withValues(alpha: 0.5),
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: Center(
                  child: Icon(
                    icon,
                    size: 24.r,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
              ),
              SizedBox(width: 12.w),
              // Content
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            notification.title,
                            style: AppStyles.f16w600.copyWith(
                              color: notification.read
                                  ? Theme.of(context).colorScheme.onSurface
                                        .withValues(alpha: 0.5)
                                  : Theme.of(context).colorScheme.onSurface,
                            ),
                          ),
                        ),
                        if (!notification.read)
                          Container(
                            width: 8.r,
                            height: 8.r,
                            decoration: const BoxDecoration(
                              color: Color(0xFF00C300),
                              shape: BoxShape.circle,
                            ),
                          ),
                      ],
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      notification.body,
                      style: AppStyles.f14w400.copyWith(
                        color: Theme.of(
                          context,
                        ).colorScheme.onSurface.withValues(alpha: 0.5),
                      ),
                    ),
                    SizedBox(height: 4.h),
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
            ],
          ),
        ),
      ),
    );
  }
}
