import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../domain/entities/geolocation_weather.dart';
import '../../../domain/entities/weather_summary/weather_summary.dart';

part 'geolocation_weather_model.freezed.dart';
part 'geolocation_weather_model.g.dart';

@freezed
abstract class GeolocationWeatherModel with _$GeolocationWeatherModel {
  @JsonSerializable(explicitToJson: true)
  const factory GeolocationWeatherModel({
    required CoordModel coord,
    required List<WeatherModel> weather,
    required String base,
    required MainModel main,
    required int visibility,
    required WindModel wind,
    RainModel? rain,
    required CloudsModel clouds,
    required int dt,
    required SysModel sys,
    required int timezone,
    required int id,
    required String name,
    required int cod,
  }) = _GeolocationWeatherModel;

  const GeolocationWeatherModel._();

  factory GeolocationWeatherModel.fromJson(Map<String, dynamic> json) =>
      _$GeolocationWeatherModelFromJson(json);

  GeolocationWeather toEntity() {
    return GeolocationWeather(
      coord: coord.toEntity(),
      weather: weather.map((w) => w.toEntity()).toList(),
      base: base,
      main: main.toEntity(),
      visibility: visibility,
      wind: wind.toEntity(),
      rain: rain?.toEntity() ?? Rain(the1H: 0.0),
      clouds: clouds.toEntity(),
      dt: dt,
      sys: sys.toEntity(),
      timezone: timezone,
      id: id,
      name: name,
      cod: cod,
    );
  }

  /// Convert to lightweight WeatherSummary for UI consumption
  WeatherSummary toSummary() {
    return WeatherSummary(
      tempC: main.temp,
      feelsLikeC: main.feelsLike,
      conditionId: weather.first.id,
      main: weather.first.main,
      description: weather.first.description,
      iconCode: weather.first.icon,
      locationName: name,
      timestamp: dt,
      windSpeed: wind.speed,
      humidity: main.humidity,
      rain1h: rain?.oneHour,
      clouds: clouds.all,
    );
  }
}

@freezed
abstract class CloudsModel with _$CloudsModel {
  const factory CloudsModel({required int all}) = _CloudsModel;

  const CloudsModel._();

  factory CloudsModel.fromJson(Map<String, dynamic> json) =>
      _$CloudsModelFromJson(json);

  Clouds toEntity() => Clouds(all: all);
}

@freezed
abstract class CoordModel with _$CoordModel {
  const factory CoordModel({required double lon, required double lat}) =
      _CoordModel;

  const CoordModel._();

  factory CoordModel.fromJson(Map<String, dynamic> json) =>
      _$CoordModelFromJson(json);

  Coord toEntity() => Coord(lon: lon, lat: lat);
}

@freezed
abstract class MainModel with _$MainModel {
  const factory MainModel({
    required double temp,
    required double feelsLike,
    required double tempMin,
    required double tempMax,
    required int pressure,
    required int humidity,
    required int seaLevel,
    required int grndLevel,
  }) = _MainModel;

  const MainModel._();

  factory MainModel.fromJson(Map<String, dynamic> json) =>
      _$MainModelFromJson(json);

  Main toEntity() {
    return Main(
      temp: temp,
      feelsLike: feelsLike,
      tempMin: tempMin,
      tempMax: tempMax,
      pressure: pressure,
      humidity: humidity,
      seaLevel: seaLevel,
      grndLevel: grndLevel,
    );
  }
}

@freezed
abstract class RainModel with _$RainModel {
  const factory RainModel({@JsonKey(name: '1h') required double oneHour}) =
      _RainModel;

  const RainModel._();

  factory RainModel.fromJson(Map<String, dynamic> json) =>
      _$RainModelFromJson(json);

  Rain toEntity() => Rain(the1H: oneHour);
}

@freezed
abstract class SysModel with _$SysModel {
  const factory SysModel({
    required int type,
    required int id,
    required String country,
    required int sunrise,
    required int sunset,
  }) = _SysModel;

  const SysModel._();

  factory SysModel.fromJson(Map<String, dynamic> json) =>
      _$SysModelFromJson(json);

  Sys toEntity() {
    return Sys(
      type: type,
      id: id,
      country: country,
      sunrise: sunrise,
      sunset: sunset,
    );
  }
}

@freezed
abstract class WeatherModel with _$WeatherModel {
  const factory WeatherModel({
    required int id,
    required String main,
    required String description,
    required String icon,
  }) = _WeatherModel;

  const WeatherModel._();

  factory WeatherModel.fromJson(Map<String, dynamic> json) =>
      _$WeatherModelFromJson(json);

  Weather toEntity() {
    return Weather(id: id, main: main, description: description, icon: icon);
  }
}

@freezed
abstract class WindModel with _$WindModel {
  const factory WindModel({
    required double speed,
    required int deg,
    double? gust,
  }) = _WindModel;

  const WindModel._();

  factory WindModel.fromJson(Map<String, dynamic> json) =>
      _$WindModelFromJson(json);

  Wind toEntity() => Wind(speed: speed, deg: deg, gust: gust);
}
