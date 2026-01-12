part of 'failure.dart';

class NetworkError extends Failure {
  const NetworkError();
}

class UnauthorizedError extends Failure {
  const UnauthorizedError();
}

class ForbiddenError extends Failure {
  final String? message;

  const ForbiddenError(this.message);
}

class DataParsingException extends Failure {
  const DataParsingException();
}

class ServerError extends Failure {
  const ServerError();
}

class NotFoundError extends Failure {
  const NotFoundError();
}

class NotAcceptable extends Failure {
  final String message;
  const NotAcceptable(this.message);
}

class UnprocessableContent extends Failure {
  final String message;
  final Map<String, dynamic> errors;
  const UnprocessableContent(this.message, this.errors);

  /// Formats all validation errors into a single string separated by newlines
  String get formattedErrors {
    if (errors.isEmpty) return message;
    return errors.values.expand((errorList) => errorList).join('\n');
  }
}

class UnexpectedError extends Failure {
  final String? message;
  const UnexpectedError({this.message});
}

class LocationServiceDisabled extends Failure {
  const LocationServiceDisabled();
}

class LocationPermissionDenied extends Failure {
  const LocationPermissionDenied();
}

class LocationPermissionDeniedForever extends Failure {
  const LocationPermissionDeniedForever();
}
