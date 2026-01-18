import 'package:fpdart/fpdart.dart';

import '../../../../core/error/failure.dart';
import '../entities/weather_summary.dart';
import '../repositories/hub_repository.dart';

/// Use case for fetching weather data for a specific location
/// Returns a lightweight WeatherSummary for UI consumption
class GetWeather {
  final HubRepository _repository;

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
    required String language,
  }) {
    return _repository.getWeatherSummary(
      latitude: latitude,
      longitude: longitude,
      language: language,
    );
  }
}
