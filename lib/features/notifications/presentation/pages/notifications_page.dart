import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart' hide DeviceType;
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/dependencies/injection_container.dart';
import '../../../../core/theme/app_styles.dart';
import '../../../../core/utilities/timeago_formatter.dart';
import '../../../../shared/domain/values/device_type.dart';
import '../../domain/entities/app_notification.dart';
import '../../domain/repositories/notifications_repository.dart';
import '../cubit/notifications_cubit.dart';
import '../../../../shared/presentation/widgets/notification_detail_sheet.dart';

part '../widgets/filter_chip.dart';
part '../widgets/notification_item.dart';

class NotificationsPage extends StatelessWidget {
  const NotificationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => NotificationsCubit(getIt<NotificationsRepository>()),
      child: const _NotificationsPageContent(),
    );
  }
}

class _NotificationsPageContent extends StatelessWidget {
  const _NotificationsPageContent();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      appBar: AppBar(
        leading: BackButton(
          onPressed: () => context.pop(),
          color: Theme.of(context).colorScheme.onSurface,
        ),
        backgroundColor: Theme.of(context).colorScheme.surface,
        title: Text(
          AppStrings.notifications,
          style: AppStyles.f20w600.copyWith(
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
        shape: Border(
          bottom: BorderSide(
            color: Theme.of(
              context,
            ).colorScheme.onSurface.withValues(alpha: 0.1),
            width: 0.8.r,
          ),
        ),
      ),
      body: Column(
        children: [
          _buildFilterChips(context),
          Expanded(
            child: BlocBuilder<NotificationsCubit, NotificationsState>(
              builder: (context, state) {
                return state.when(
                  loading: () =>
                      const Center(child: CircularProgressIndicator()),
                  success: (notifications, activeFilter) {
                    if (notifications.isEmpty) {
                      return Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              LucideIcons.bellOff,
                              size: 64.r,
                              color: Theme.of(
                                context,
                              ).colorScheme.onSurface.withValues(alpha: 0.3),
                            ),
                            10.verticalSpace,
                            Text(
                              AppStrings.noNotifications,
                              style: AppStyles.f16w400.copyWith(
                                color: Theme.of(
                                  context,
                                ).colorScheme.onSurface.withValues(alpha: 0.5),
                              ),
                            ),
                          ],
                        ),
                      );
                    }
                    return ListView.builder(
                      itemCount: notifications.length,
                      itemBuilder: (context, index) {
                        final notification = notifications[index];
                        return Dismissible(
                          key: Key('notification_${notification.id}'),
                          direction: DismissDirection.endToStart,
                          background: Container(
                            alignment: Alignment.centerRight,
                            padding: EdgeInsets.only(right: 20.w),
                            color: Theme.of(context).colorScheme.error,
                            child: Icon(
                              LucideIcons.trash2,
                              color: Theme.of(context).colorScheme.onError,
                              size: 24.r,
                            ),
                          ),
                          onDismissed: (direction) {
                            context
                                .read<NotificationsCubit>()
                                .deleteNotification(notification.id);
                          },
                          child: _NotificationItem(notification: notification),
                        );
                      },
                    );
                  },
                  error: (message) => Center(
                    child: Text(
                      message,
                      style: AppStyles.f16w400.copyWith(
                        color: Theme.of(context).colorScheme.error,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChips(BuildContext context) {
    return BlocBuilder<NotificationsCubit, NotificationsState>(
      builder: (context, state) {
        final activeFilter = state.maybeWhen(
          success: (_, filter) => filter,
          orElse: () => NotificationFilter.all,
        );

        return Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 20.w),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _FilterChip(
                  label: AppStrings.all,
                  isActive: activeFilter == NotificationFilter.all,
                  onTap: () => context.read<NotificationsCubit>().setFilter(
                    NotificationFilter.all,
                  ),
                ),
                SizedBox(width: 8.w),
                _FilterChip(
                  label: AppStrings.devices,
                  isActive: activeFilter == NotificationFilter.devices,
                  onTap: () => context.read<NotificationsCubit>().setFilter(
                    NotificationFilter.devices,
                  ),
                ),
                SizedBox(width: 8.w),
                _FilterChip(
                  label: AppStrings.system,
                  isActive: activeFilter == NotificationFilter.system,
                  onTap: () => context.read<NotificationsCubit>().setFilter(
                    NotificationFilter.system,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
