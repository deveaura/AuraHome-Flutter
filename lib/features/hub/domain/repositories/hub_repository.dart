import 'package:fpdart/fpdart.dart';

import '../../../../core/error/failure.dart';
import '../entities/weather_summary.dart';

abstract class HubRepository {
  TaskEither<Failure, WeatherSummary> getWeatherSummary({
    required double latitude,
    required double longitude,
    required String language,
  });
}
