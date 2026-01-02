import 'package:freezed_annotation/freezed_annotation.dart';

part 'weather_summary.freezed.dart';

/// Lightweight weather summary entity for UI consumption
/// Contains essential weather data mapped from OpenWeatherMap API
@freezed
abstract class WeatherSummary with _$WeatherSummary {
  const factory WeatherSummary({
    /// Temperature in Celsius
    required double tempC,

    /// Feels like temperature in Celsius
    required double feelsLikeC,

    /// OpenWeatherMap condition ID (e.g., 200 for thunderstorm, 800 for clear)
    required int conditionId,

    /// Weather main group (e.g., "Rain", "Clear", "Clouds")
    required String main,

    /// Detailed weather description (e.g., "light rain", "clear sky")
    required String description,

    /// OpenWeatherMap icon code (e.g., "10d", "01n") - d=day, n=night
    required String iconCode,

    /// City/location name
    required String locationName,

    /// Unix timestamp of weather data
    required int timestamp,

    /// Wind speed in m/s
    required double windSpeed,

    /// Humidity percentage
    required int humidity,

    /// Rainfall in last hour (mm), nullable
    double? rain1h,

    /// Cloud coverage percentage
    required int clouds,
  }) = _WeatherSummary;
}
