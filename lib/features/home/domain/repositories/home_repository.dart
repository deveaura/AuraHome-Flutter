import 'package:fpdart/fpdart.dart';

import '../../../../core/error/failure.dart';
import '../entities/geolocation_weather.dart';
import '../entities/weather_summary/weather_summary.dart';

abstract class HomeRepository {
  TaskEither<Failure, GeolocationWeather> getWeather({
    required double latitude,
    required double longitude,
  });

  TaskEither<Failure, WeatherSummary> getWeatherSummary({
    required double latitude,
    required double longitude,
  });
}
