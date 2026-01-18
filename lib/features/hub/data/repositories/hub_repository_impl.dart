import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/utilities/logger.dart';
import '../../domain/entities/weather_summary.dart';
import '../../domain/repositories/hub_repository.dart';
import '../datasources/weather_remote_datasource.dart';

class HubRepositoryImpl implements HubRepository {
  final WeatherRemoteDataSource _weatherRemote;

  const HubRepositoryImpl({
    required WeatherRemoteDataSource weatherRemoteDataSource,
  }) : _weatherRemote = weatherRemoteDataSource;

  @override
  TaskEither<Failure, WeatherSummary> getWeatherSummary({
    required double latitude,
    required double longitude,
    required String language,
  }) {
    return TaskEither.tryCatch(
      () async {
        final weatherModel = await _weatherRemote.getWeatherDataByGeolocation(
          latitude: latitude,
          longitude: longitude,
          language: language,
        );
        return weatherModel.toSummary();
      },
      (error, stackTrace) {
        if (error is! DioException) {
          logger.severe(
            "[Get Weather Summary] Failed to get weather summary",
            error,
            stackTrace,
          );
        }
        return Failure.handleError(error);
      },
    );
  }
}
