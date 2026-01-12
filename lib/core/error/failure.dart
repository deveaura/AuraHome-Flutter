import 'package:dio/dio.dart';

import '../constants/app_strings.dart';

part 'failure_types.dart';

sealed class Failure {
  const Failure();

  @override
  String toString() => switch (this) {
    UnexpectedError(message: final message) =>
      message ?? AppStrings.unexpectedError,
    NetworkError() => AppStrings.networkError,
    DataParsingException() => AppStrings.dataParsingError,
    ServerError() => AppStrings.serverError,
    ForbiddenError(message: final message) =>
      message ?? AppStrings.forbiddenError,
    UnauthorizedError() => AppStrings.unauthorizedError,
    NotAcceptable(message: final message) => message,
    UnprocessableContent(message: final message) => message,
    NotFoundError() => AppStrings.notFoundError,
    LocationServiceDisabled() => AppStrings.locationServiceDisabled,
    LocationPermissionDenied() => AppStrings.locationPermissionDenied,
    LocationPermissionDeniedForever() =>
      AppStrings.locationPermissionDeniedForever,
  };

  static Failure handleError(dynamic error) {
    if (error is DioException) {
      switch (error) {
        // Network Error
        case DioException(
          type: DioExceptionType.connectionTimeout ||
              DioExceptionType.sendTimeout ||
              DioExceptionType.receiveTimeout ||
              DioExceptionType.connectionError,
        ):
          return const NetworkError();

        // Unauthorized Error
        case DioException(
          type: DioExceptionType.badResponse,
          response: Response(statusCode: 401),
        ):
          return const UnauthorizedError();

        // Forbidden Error
        case DioException(
          type: DioExceptionType.badResponse,
          response: Response(statusCode: 403),
        ):
          return ForbiddenError(error.response?.data['message']);

        // Not Found Error
        case DioException(
          type: DioExceptionType.badResponse,
          response: Response(statusCode: 404),
        ):
          return NotFoundError();

        // Not Acceptable Error
        case DioException(
          type: DioExceptionType.badResponse,
          response: Response(statusCode: 406),
        ):
          return NotAcceptable(error.response?.data['message']);

        // Unprocessable Content Error
        case DioException(
          type: DioExceptionType.badResponse,
          response: Response(statusCode: 422),
        ):
          return UnprocessableContent(
            error.response?.data['message'] ?? error.response?.data['error'],
            error.response?.data['errors'],
          );

        // Server Error
        case DioException(
          type: DioExceptionType.badResponse,
          response: Response(statusCode: 500),
        ):
          return const ServerError();
        default:
          return const UnexpectedError();
      }
    } else if (error is FormatException) {
      return const DataParsingException();
    }
    if (error is String) {
      return UnexpectedError(message: error);
    }
    return const UnexpectedError();
  }

  /// If [Failure] is of type [UnauthorizedError] or [NetworkError], this method
  /// shows `TokenManagementWidget` dialog for checking the network status and
  /// refreshing the access token. Then, it returns an empty `String`. Otherwise,
  /// [Failure] gets returned as a `String`.
  /* String resolve(BuildContext context) {
    if (this is UnauthorizedError || this is NetworkError) {
      TokenManagementWidget.show(
        AppRouter.rootNavKey.currentContext!,
        userRootNavigator: true,
      );
      return "";
    } else {
      return toString();
    }
  } */
}
