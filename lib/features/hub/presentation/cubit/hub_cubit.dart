import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:geolocator/geolocator.dart';

import '../../../../core/error/failure.dart';
import '../../domain/entities/weather_summary.dart';
import '../../domain/usecases/get_weather.dart';

part 'hub_state.dart';
part 'hub_cubit.freezed.dart';

class HubCubit extends Cubit<HubState> {
  final GetWeather _getWeather;

  HubCubit({required GetWeather getWeather})
    : _getWeather = getWeather,
      super(const HubState());

  WeatherSummary? _cachedWeather;
  DateTime? _weatherCacheTime;
  static const _weatherCacheDuration = Duration(minutes: 10);

  void setIndex(int index) {
    emit(state.copyWith(pageIndex: index));
  }

  void navigateToPage(int index) {
    emit(state.copyWith(pageIndex: index, shouldAnimateToPage: true));
  }

  Future<void> fetchWeather({required String language}) async {
    if (_isWeatherCacheValid) {
      emit(
        state.copyWith(weatherState: HubWeatherState.loaded(_cachedWeather!)),
      );
      return;
    }

    emit(state.copyWith(weatherState: const HubWeatherState.loading()));

    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        emit(
          state.copyWith(
            weatherState: const HubWeatherState.error(
              LocationServiceDisabled(),
            ),
          ),
        );
        return;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          emit(
            state.copyWith(
              weatherState: const HubWeatherState.error(
                LocationPermissionDenied(),
              ),
            ),
          );
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        emit(
          state.copyWith(
            weatherState: const HubWeatherState.error(
              LocationPermissionDeniedForever(),
            ),
          ),
        );
        return;
      }

      final position = await Geolocator.getCurrentPosition();

      final result = await _getWeather(
        latitude: position.latitude,
        longitude: position.longitude,
        language: language,
      ).run();

      result.match(
        (failure) =>
            emit(state.copyWith(weatherState: HubWeatherState.error(failure))),
        (weather) {
          _cachedWeather = weather;
          _weatherCacheTime = DateTime.now();
          emit(state.copyWith(weatherState: HubWeatherState.loaded(weather)));
        },
      );
    } catch (e) {
      emit(
        state.copyWith(
          weatherState: HubWeatherState.error(Failure.handleError(e)),
        ),
      );
    }
  }

  Future<void> refreshWeather({required String local}) async {
    _cachedWeather = null;
    _weatherCacheTime = null;
    await fetchWeather(language: local);
  }

  bool get _isWeatherCacheValid {
    if (_cachedWeather == null || _weatherCacheTime == null) return false;
    return DateTime.now().difference(_weatherCacheTime!) <
        _weatherCacheDuration;
  }
}
