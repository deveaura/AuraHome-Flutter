import 'package:fpdart/fpdart.dart';

import '../../../../core/error/failure.dart';
import '../entities/geolocation_weather.dart';

abstract class HomeRepository {
  TaskEither<Failure, GeolocationWeather> getWeather({
    required double latitude,
    required double longitude,
  });
}
