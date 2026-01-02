part of 'home_cubit.dart';

@freezed
class HomeState with _$HomeState {
  const factory HomeState.initial() = _Initial;

  const factory HomeState.fetchingDevices() = _FetchingDevices;
  const factory HomeState.fetchedDevices({required List<Device> devices}) =
      _FetchedDevices;
  const factory HomeState.devicesError(String message) = _DevicesError;
}
