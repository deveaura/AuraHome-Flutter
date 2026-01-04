part of 'hub_cubit.dart';

@freezed
abstract class HubState with _$HubState {
  const factory HubState({
    @Default(0) int pageIndex,
    @Default(HubWeatherState.initial()) HubWeatherState weatherState,
    @Default(false) bool shouldAnimateToPage,
  }) = _HubState;
}

@freezed
class HubWeatherState with _$HubWeatherState {
  const factory HubWeatherState.initial() = _WeatherInitial;
  const factory HubWeatherState.loading() = _WeatherLoading;
  const factory HubWeatherState.loaded(WeatherSummary weather) = _WeatherLoaded;
  const factory HubWeatherState.error(Failure failure) = _WeatherError;
}
