import 'package:fpdart/fpdart.dart';

import '../../../../core/error/failure.dart';
import '../repositories/notifications_repository.dart';

class InsertNotification {
  final NotificationsRepository _repository;

  InsertNotification(this._repository);

  TaskEither<Failure, int> call({
    required String title,
    required String body,
    required String deviceToken,
    required String deviceType,
    required String alertType,
    required String value,
    String? threshold,
  }) {
    return _repository.insertNotification(
      title: title,
      body: body,
      deviceToken: deviceToken,
      deviceType: deviceType,
      alertType: alertType,
      value: value,
      threshold: threshold,
    );
  }
}
