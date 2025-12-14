part of 'device_cubit.dart';

@freezed
abstract class DeviceState with _$DeviceState {
  const factory DeviceState.initial() = _Initial;

  const factory DeviceState.updatingLocation() = _UpdatingLocation;
  const factory DeviceState.updatedLocation() = _UpdatedLocation;
  const factory DeviceState.errorUpdatingLocation(String message) =
      _ErrorUpdatingLocation;
}
