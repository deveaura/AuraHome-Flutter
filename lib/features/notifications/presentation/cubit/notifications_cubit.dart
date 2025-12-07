import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/database/app_database.dart';

part 'notifications_state.dart';
part 'notifications_cubit.freezed.dart';

class NotificationsCubit extends Cubit<NotificationsState> {
  NotificationsCubit(this._database)
    : super(const NotificationsState.loading()) {
    _init();
  }

  final AppDatabase _database;
  StreamSubscription<List<NotificationRow>>? _notificationsSubscription;
  NotificationFilter _activeFilter = NotificationFilter.all;
  List<NotificationRow> _allNotifications = [];

  void _init() {
    // Watch all notifications from database reactively
    _notificationsSubscription = _database.notificationsDao
        .watchAllNotifications()
        .listen(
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

  void _applyFilter() {
    if (isClosed) return;

    List<NotificationRow> filteredNotifications;

    switch (_activeFilter) {
      case NotificationFilter.security:
        filteredNotifications = _allNotifications
            .where(
              (n) =>
                  n.alertType.toLowerCase().contains('security') ||
                  n.alertType.toLowerCase().contains('door') ||
                  n.alertType.toLowerCase().contains('lock') ||
                  n.alertType.toLowerCase().contains('guard') ||
                  n.alertType.toLowerCase().contains('emergency'),
            )
            .toList();
        break;
      case NotificationFilter.sensors:
        filteredNotifications = _allNotifications
            .where(
              (n) =>
                  n.alertType.toLowerCase().contains('sensor') ||
                  n.alertType.toLowerCase().contains('temperature') ||
                  n.alertType.toLowerCase().contains('gas') ||
                  n.alertType.toLowerCase().contains('smoke') ||
                  n.alertType.toLowerCase().contains('motion'),
            )
            .toList();
        break;
      case NotificationFilter.system:
        filteredNotifications = _allNotifications
            .where(
              (n) =>
                  n.alertType.toLowerCase().contains('system') ||
                  n.alertType.toLowerCase().contains('update') ||
                  n.alertType.toLowerCase().contains('maintenance'),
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
