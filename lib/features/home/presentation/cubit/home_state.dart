part of 'home_cubit.dart';

@freezed
class HomeState with _$HomeState {
  const factory HomeState.initial() = _Initial;

  const factory HomeState.fetchingWeather() = _FetchingWeather;
  const factory HomeState.fetchedWeather({
    required GeolocationWeather weather,
  }) = _FetchedWeather;
  const factory HomeState.weatherError(String message) = _WeatherError;

  const factory HomeState.fetchingDevices() = _FetchingDevices;
  const factory HomeState.fetchedDevices({required List<Device> devices}) =
      _FetchedDevices;
  const factory HomeState.devicesError(String message) = _DevicesError;
}
