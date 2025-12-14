import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/usecases/update_device_location.dart';

part 'device_state.dart';
part 'device_cubit.freezed.dart';

class DeviceCubit extends Cubit<DeviceState> {
  final UpdateDeviceLocation _updateDeviceLocation;

  DeviceCubit({required UpdateDeviceLocation updateDeviceLocation})
    : _updateDeviceLocation = updateDeviceLocation,
      super(DeviceState.initial());

  Future<void> modifyDeviceLocation(int deviceId, String newLocation) async {
    emit(DeviceState.updatingLocation());
    final result = await _updateDeviceLocation(deviceId, newLocation).run();

    if (isClosed) return;

    result.fold(
      (failure) => emit(DeviceState.errorUpdatingLocation(failure.toString())),
      (_) => emit(DeviceState.updatedLocation()),
    );
  }
}
