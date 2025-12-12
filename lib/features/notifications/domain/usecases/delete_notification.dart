import 'package:fpdart/fpdart.dart';

import '../../../../core/error/failure.dart';
import '../repositories/notifications_repository.dart';

class DeleteNotification {
  final NotificationsRepository _repository;

  DeleteNotification(this._repository);

  TaskEither<Failure, void> call(int id) {
    return _repository.deleteNotification(id);
  }
}
