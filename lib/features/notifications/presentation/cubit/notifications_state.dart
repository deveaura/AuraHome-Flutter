part of 'notifications_cubit.dart';

enum NotificationFilter { all, security, sensors, system }

@freezed
class NotificationsState with _$NotificationsState {
  const factory NotificationsState.loading() = _Loading;
  const factory NotificationsState.success({
    required List<NotificationRow> notifications,
    required NotificationFilter activeFilter,
  }) = _Success;
  const factory NotificationsState.error(String message) = _Error;
}
