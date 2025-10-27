part of 'failure.dart';

class NetworkError extends Failure {
  const NetworkError();
}

class UnauthorizedError extends Failure {
  const UnauthorizedError();
}

class ForbiddenError extends Failure {
  const ForbiddenError();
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
  const UnprocessableContent(this.message);
}

class UnexpectedError extends Failure {
  final String? message;
  const UnexpectedError({this.message});
}
