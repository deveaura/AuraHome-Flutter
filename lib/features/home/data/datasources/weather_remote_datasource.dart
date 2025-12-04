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
    final url = ApiUrls.weatherUrl;
    final queryParameters = {
      'lat': latitude.toString(),
      'lon': longitude.toString(),
      'appid': '697220dd9d7305188eda627cf4ed10bb',
    };

    final response = await ApiService.get(
      url: url,
      queryParameters: queryParameters,
    );
    return GeolocationWeatherModel.fromJson(response.data);
  }
}
