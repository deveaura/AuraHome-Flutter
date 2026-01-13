import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/dependencies/injection_container.dart';
import '../../../../core/theme/app_styles.dart';
import '../../../home/domain/entities/device.dart';
import '../../../notifications/notifications.dart';
import 'device_card_decoration.dart';
import 'recent_event_item.dart';

/// Builds the recent events section showing device-related notifications
class RecentEventsSection extends StatelessWidget {
  const RecentEventsSection({super.key, required this.device});

  final Device device;

  @override
  Widget build(BuildContext context) {
    final notificationsRepository = getIt<NotificationsRepository>();

    return StreamBuilder<List<AppNotification>>(
      stream: notificationsRepository.watchAllNotifications(),
      builder: (context, snapshot) {
        // Filter notifications for this specific device and take most recent 5
        final deviceNotifications = snapshot.hasData
            ? snapshot.data!
                  .where((notification) {
                    // Only include device notifications that match this device
                    if (notification.type != NotificationType.device) {
                      return false;
                    }
                    final data = notification.data;
                    if (data is DeviceData) {
                      return data.deviceToken == device.deviceToken;
                    }
                    return false;
                  })
                  .toList()
                  .reversed
                  .take(5)
                  .toList()
            : <AppNotification>[];

        return Container(
          width: double.infinity,
          padding: EdgeInsets.all(16.r),
          decoration: DeviceCardDecoration.build(context),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                AppStrings.recentEvents,
                style: AppStyles.f16w600.copyWith(
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
              SizedBox(height: 12.h),
              if (deviceNotifications.isEmpty)
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 16.h),
                  child: Center(
                    child: Text(
                      AppStrings.nothingToShow,
                      style: AppStyles.f14w400.copyWith(
                        color: Theme.of(
                          context,
                        ).colorScheme.onSurface.withValues(alpha: 0.5),
                      ),
                    ),
                  ),
                )
              else
                ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: deviceNotifications.length,
                  separatorBuilder: (context, index) => SizedBox(height: 8.h),
                  itemBuilder: (context, index) {
                    return RecentEventItem(
                      notification: deviceNotifications[index],
                    );
                  },
                ),
            ],
          ),
        );
      },
    );
  }
}
