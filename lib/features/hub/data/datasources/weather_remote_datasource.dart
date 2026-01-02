import '../../../../core/constants/api_urls.dart';
import '../../../../core/services/api_service.dart';
import '../models/geolocation_weather_model/geolocation_weather_model.dart';

abstract class WeatherRemoteDataSource {
  Future<GeolocationWeatherModel> getWeatherDataByGeolocation({
    required double latitude,
    required double longitude,
  });
}

class WeatherRemoteDataSourceImpl implements WeatherRemoteDataSource {
  @override
  Future<GeolocationWeatherModel> getWeatherDataByGeolocation({
    required double latitude,
    required double longitude,
  }) async {
    const apiKey = String.fromEnvironment('OPENWEATHER_API_KEY');
    if (apiKey.isEmpty) {
      throw Exception(
        'OPENWEATHER_API_KEY not set. '
        'Run with: flutter run --dart-define=OPENWEATHER_API_KEY=your_key',
      );
    }

    final queryParameters = {
      'lat': latitude.toString(),
      'lon': longitude.toString(),
      'appid': apiKey,
      'units': 'metric', // Get temperatures in Celsius
      'lang': 'en', // TODO: Support dynamic locale from app settings
    };

    final response = await ApiService.get(
      url: ApiUrls.weatherBase,
      queryParameters: queryParameters,
    );
    return GeolocationWeatherModel.fromJson(response.data);
  }
}
