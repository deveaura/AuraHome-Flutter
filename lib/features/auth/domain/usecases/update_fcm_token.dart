import 'package:fpdart/fpdart.dart';

import '../../../../core/error/failure.dart';
import '../repositories/auth_repository.dart';

/// Use case to update the FCM token on the backend.
/// This should be called after login and when the FCM token refreshes.
class UpdateFcmToken {
  final AuthRepository _repository;

  const UpdateFcmToken(this._repository);

  TaskEither<Failure, void> call(String fcmToken) {
    return _repository.updateFcmToken(fcmToken);
  }
}
