import 'package:fpdart/fpdart.dart';

import '../../../../core/error/failure.dart';
import '../repositories/notifications_repository.dart';

class MarkNotificationAsRead {
  final NotificationsRepository _repository;

  MarkNotificationAsRead(this._repository);

  TaskEither<Failure, void> call(int id) {
    return _repository.markAsRead(id);
  }
}
