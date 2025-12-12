import 'package:fpdart/fpdart.dart';

import '../../../../core/error/failure.dart';
import '../entities/app_notification.dart';
import '../repositories/notifications_repository.dart';

class GetAllNotifications {
  final NotificationsRepository _repository;

  GetAllNotifications(this._repository);

  TaskEither<Failure, List<AppNotification>> call() {
    return _repository.getAllNotifications();
  }
}
