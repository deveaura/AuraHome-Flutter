import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/utilities/logger.dart';
import '../../domain/entities/geolocation_weather.dart';
import '../../domain/entities/weather_summary/weather_summary.dart';
import '../../domain/repositories/hub_repository.dart';
import '../datasources/weather_remote_datasource.dart';

class HubRepositoryImpl implements HubRepository {
  final WeatherRemoteDataSource _weatherRemote;

  const HubRepositoryImpl({
    required WeatherRemoteDataSource weatherRemoteDataSource,
  }) : _weatherRemote = weatherRemoteDataSource;

  @override
  TaskEither<Failure, GeolocationWeather> getWeather({
    required double latitude,
    required double longitude,
  }) {
    return TaskEither.tryCatch(
      () async {
        final weatherModel = await _weatherRemote.getWeatherDataByGeolocation(
          latitude: latitude,
          longitude: longitude,
        );
        return weatherModel.toEntity();
      },
      (error, stackTrace) {
        if (error is! DioException) {
          logger.severe(
            "[Get Weather] Failed to get weather information",
            error,
            stackTrace,
          );
        }
        return Failure.handleError(error);
      },
    );
  }

  @override
  TaskEither<Failure, WeatherSummary> getWeatherSummary({
    required double latitude,
    required double longitude,
  }) {
    return TaskEither.tryCatch(
      () async {
        final weatherModel = await _weatherRemote.getWeatherDataByGeolocation(
          latitude: latitude,
          longitude: longitude,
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
