import 'package:fpdart/fpdart.dart';

import '../../../../core/error/failure.dart';
import '../entities/weather_summary/weather_summary.dart';
import '../repositories/home_repository.dart';

/// Use case for fetching weather data for a specific location
/// Returns a lightweight WeatherSummary for UI consumption
class GetWeather {
  final HomeRepository _repository;

  const GetWeather(this._repository);

  /// Fetch weather summary for given coordinates
  ///
  /// Parameters:
  /// - `latitude`: Location latitude
  /// - `longitude`: Location longitude
  ///
  /// Returns TaskEither with Failure or WeatherSummary
  TaskEither<Failure, WeatherSummary> call({
    required double latitude,
    required double longitude,
  }) {
    return _repository.getWeatherSummary(
      latitude: latitude,
      longitude: longitude,
    );
  }
}
