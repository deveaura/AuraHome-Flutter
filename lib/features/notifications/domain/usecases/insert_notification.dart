import 'package:fpdart/fpdart.dart';

import '../../../../core/error/failure.dart';
import '../repositories/notifications_repository.dart';

class InsertNotification {
  final NotificationsRepository _repository;

  InsertNotification(this._repository);

  TaskEither<Failure, int> call({
    required String title,
    required String body,
    required String type,
    String? data,
  }) {
    return _repository.insertNotification(
      title: title,
      body: body,
      type: type,
      data: data,
    );
  }
}
