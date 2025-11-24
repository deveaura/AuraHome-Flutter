part of 'home_cubit.dart';

@freezed
class HomeState with _$HomeState {
  const factory HomeState.initial() = _Initial;

  const factory HomeState.fetchingGeolocation() = _FetchingGeolocation;
  const factory HomeState.fetchedGeolocation({required Position position}) =
      _FetchedIpGeolocation;
  const factory HomeState.geolocationError(String message) = _GeolocationError;

  const factory HomeState.fetchingWeather() = _FetchingWeather;
  const factory HomeState.fetchedWeather({
    required GeolocationWeather weather,
  }) = _FetchedWeather;
  const factory HomeState.weatherError(String message) = _WeatherError;
}
