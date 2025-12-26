import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:geolocator/geolocator.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/utilities/logger.dart';
import '../../domain/entities/device.dart';
import '../../domain/entities/weather_summary.dart';
import '../../domain/usecases/get_devices.dart';
import '../../domain/usecases/get_weather.dart';

part 'home_state.dart';
part 'home_cubit.freezed.dart';

class HomeCubit extends Cubit<HomeState> {
  final GetDevices _getDevices;
  final GetWeather _getWeather;

  HomeCubit({required GetDevices getDevices, required GetWeather getWeather})
    : _getDevices = getDevices,
      _getWeather = getWeather,
      super(HomeState.initial());

  bool isInitialized = false;
  WeatherSummary? _cachedWeather;
  DateTime? _weatherCacheTime;

  // Cache TTL: 10 minutes
  static const _weatherCacheDuration = Duration(minutes: 10);

  Future<void> initialize() async {
    if (isInitialized) return;
    isInitialized = true;

    // Fetch devices (critical) and weather (optional) in parallel
    // Weather failures won't block initialization
    await Future.wait([
      fetchDevices(),
      fetchWeather().catchError((error) {
        logger.warning('[Home Cubit] Weather fetch failed during init: $error');
        // Silently handle - weather will show error state in UI
      }),
    ]);
  }

  /// Check if cached weather is still valid
  bool get _isWeatherCacheValid {
    if (_cachedWeather == null || _weatherCacheTime == null) return false;
    return DateTime.now().difference(_weatherCacheTime!) <
        _weatherCacheDuration;
  }

  /// Fetch weather data with location permission handling
  Future<void> fetchWeather() async {
    // Return cached weather if still valid
    if (_isWeatherCacheValid && _cachedWeather != null) {
      emit(HomeState.fetchedWeather(weather: _cachedWeather!));
      return;
    }

    emit(HomeState.fetchingWeather());

    try {
      // Check location permission
      LocationPermission permission = await Geolocator.checkPermission();

      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          if (isClosed) return;
          emit(
            HomeState.weatherError(
              UnexpectedError(message: 'Location permission denied'),
            ),
          );
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        if (isClosed) return;
        emit(
          HomeState.weatherError(
            UnexpectedError(message: 'Location permission permanently denied'),
          ),
        );
        return;
      }

      // Check if location services are enabled
      final serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        if (isClosed) return;
        emit(
          HomeState.weatherError(
            UnexpectedError(message: 'Location services are disabled'),
          ),
        );
        return;
      }

      // Try to get last known position first for faster response
      Position? position = await Geolocator.getLastKnownPosition();

      // If no cached position, get current position with generous timeout
      position ??= await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.low,
          timeLimit: Duration(seconds: 20),
        ),
      );

      // Fetch weather using coordinates
      final result = await _getWeather(
        latitude: position.latitude,
        longitude: position.longitude,
      ).run();

      if (isClosed) return;

      result.fold(
        (failure) {
          logger.warning('[Home Cubit] Failed to fetch weather: $failure');
          emit(HomeState.weatherError(failure));
        },
        (weather) {
          _cachedWeather = weather;
          _weatherCacheTime = DateTime.now();
          emit(HomeState.fetchedWeather(weather: weather));
        },
      );
    } catch (error, stackTrace) {
      logger.severe('[Home Cubit] Error fetching weather', error, stackTrace);
      if (isClosed) return;
      emit(
        HomeState.weatherError(
          UnexpectedError(
            message: 'Failed to get location: ${error.toString()}',
          ),
        ),
      );
    }
  }

  /// Manually refresh weather (ignores cache)
  Future<void> refreshWeather() async {
    _cachedWeather = null;
    _weatherCacheTime = null;
    await fetchWeather();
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
