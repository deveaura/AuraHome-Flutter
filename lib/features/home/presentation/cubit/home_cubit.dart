import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/device.dart';
import '../../domain/entities/geolocation_weather.dart';
import '../../domain/usecases/get_devices.dart';

part 'home_state.dart';
part 'home_cubit.freezed.dart';

class HomeCubit extends Cubit<HomeState> {
  final GetDevices _getDevices;

  HomeCubit({required GetDevices getDevices})
    : _getDevices = getDevices,
      super(HomeState.initial());

  bool isInitialized = false;

  Future<void> initialize() async {
    if (isInitialized) return;
    isInitialized = true;

    await fetchDevices();
  }

  Future<void> fetchDevices() async {
    emit(HomeState.fetchingDevices());
    final result = await _getDevices().run();

    if (isClosed) return;

    result.fold(
      (failure) => emit(HomeState.devicesError(failure.toString())),
      (devices) => emit(HomeState.fetchedDevices(devices: devices)),
    );
  }
}
