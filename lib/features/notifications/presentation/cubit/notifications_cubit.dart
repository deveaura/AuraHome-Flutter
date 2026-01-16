import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/app_notification.dart';
import '../../domain/repositories/notifications_repository.dart';

part 'notifications_state.dart';
part 'notifications_cubit.freezed.dart';

class NotificationsCubit extends Cubit<NotificationsState> {
  NotificationsCubit(this._repository)
    : super(const NotificationsState.loading()) {
    _init();
  }

  final NotificationsRepository _repository;
  StreamSubscription<List<AppNotification>>? _notificationsSubscription;
  NotificationFilter _activeFilter = NotificationFilter.all;
  List<AppNotification> _allNotifications = [];

  void _init() {
    // Watch all notifications from repository reactively
    _notificationsSubscription = _repository.watchAllNotifications().listen(
      (notifications) {
        _allNotifications = notifications;
        _applyFilter();
      },
      onError: (error) {
        if (!isClosed) {
          emit(NotificationsState.error(error.toString()));
        }
      },
    );
  }

  void setFilter(NotificationFilter filter) {
    _activeFilter = filter;
    _applyFilter();
  }

  /// Mark a notification as read
  Future<void> markAsRead(int id) async {
    await _repository.markAsRead(id).run();
  }

  /// Delete a notification
  Future<void> deleteNotification(int id) async {
    await _repository.deleteNotification(id).run();
  }

  void _applyFilter() {
    if (isClosed) return;

    List<AppNotification> filteredNotifications;

    switch (_activeFilter) {
      case NotificationFilter.devices:
        filteredNotifications = _allNotifications
            .where((n) => n.type == NotificationType.device)
            .toList();
        break;
      case NotificationFilter.system:
        filteredNotifications = _allNotifications
            .where(
              (n) =>
                  n.type == NotificationType.subscription ||
                  n.type == NotificationType.system,
            )
            .toList();
        break;
      case NotificationFilter.all:
        filteredNotifications = _allNotifications;
    }

    // Sort by timestamp descending (newest first)
    filteredNotifications.sort((a, b) => b.timestamp.compareTo(a.timestamp));

    emit(
      NotificationsState.success(
        notifications: filteredNotifications,
        activeFilter: _activeFilter,
      ),
    );
  }

  @override
  Future<void> close() {
    _notificationsSubscription?.cancel();
    return super.close();
  }
}
