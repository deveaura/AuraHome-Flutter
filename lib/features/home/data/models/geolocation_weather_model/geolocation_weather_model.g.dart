// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'geolocation_weather_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GeolocationWeatherModel _$GeolocationWeatherModelFromJson(
  Map<String, dynamic> json,
) => _GeolocationWeatherModel(
  coord: CoordModel.fromJson(json['coord'] as Map<String, dynamic>),
  weather: (json['weather'] as List<dynamic>)
      .map((e) => WeatherModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  base: json['base'] as String,
  main: MainModel.fromJson(json['main'] as Map<String, dynamic>),
  visibility: (json['visibility'] as num).toInt(),
  wind: WindModel.fromJson(json['wind'] as Map<String, dynamic>),
  rain: json['rain'] == null
      ? null
      : RainModel.fromJson(json['rain'] as Map<String, dynamic>),
  clouds: CloudsModel.fromJson(json['clouds'] as Map<String, dynamic>),
  dt: (json['dt'] as num).toInt(),
  sys: SysModel.fromJson(json['sys'] as Map<String, dynamic>),
  timezone: (json['timezone'] as num).toInt(),
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  cod: (json['cod'] as num).toInt(),
);

Map<String, dynamic> _$GeolocationWeatherModelToJson(
  _GeolocationWeatherModel instance,
) => <String, dynamic>{
  'coord': instance.coord.toJson(),
  'weather': instance.weather.map((e) => e.toJson()).toList(),
  'base': instance.base,
  'main': instance.main.toJson(),
  'visibility': instance.visibility,
  'wind': instance.wind.toJson(),
  'rain': instance.rain?.toJson(),
  'clouds': instance.clouds.toJson(),
  'dt': instance.dt,
  'sys': instance.sys.toJson(),
  'timezone': instance.timezone,
  'id': instance.id,
  'name': instance.name,
  'cod': instance.cod,
};

_CloudsModel _$CloudsModelFromJson(Map<String, dynamic> json) =>
    _CloudsModel(all: (json['all'] as num).toInt());

Map<String, dynamic> _$CloudsModelToJson(_CloudsModel instance) =>
    <String, dynamic>{'all': instance.all};

_CoordModel _$CoordModelFromJson(Map<String, dynamic> json) => _CoordModel(
  lon: (json['lon'] as num).toDouble(),
  lat: (json['lat'] as num).toDouble(),
);

Map<String, dynamic> _$CoordModelToJson(_CoordModel instance) =>
    <String, dynamic>{'lon': instance.lon, 'lat': instance.lat};

_MainModel _$MainModelFromJson(Map<String, dynamic> json) => _MainModel(
  temp: (json['temp'] as num).toDouble(),
  feelsLike: (json['feels_like'] as num).toDouble(),
  tempMin: (json['temp_min'] as num).toDouble(),
  tempMax: (json['temp_max'] as num).toDouble(),
  pressure: (json['pressure'] as num).toInt(),
  humidity: (json['humidity'] as num).toInt(),
  seaLevel: (json['sea_level'] as num).toInt(),
  grndLevel: (json['grnd_level'] as num).toInt(),
);

Map<String, dynamic> _$MainModelToJson(_MainModel instance) =>
    <String, dynamic>{
      'temp': instance.temp,
      'feels_like': instance.feelsLike,
      'temp_min': instance.tempMin,
      'temp_max': instance.tempMax,
      'pressure': instance.pressure,
      'humidity': instance.humidity,
      'sea_level': instance.seaLevel,
      'grnd_level': instance.grndLevel,
    };

_RainModel _$RainModelFromJson(Map<String, dynamic> json) =>
    _RainModel(oneHour: (json['1h'] as num).toDouble());

Map<String, dynamic> _$RainModelToJson(_RainModel instance) =>
    <String, dynamic>{'1h': instance.oneHour};

_SysModel _$SysModelFromJson(Map<String, dynamic> json) => _SysModel(
  type: (json['type'] as num).toInt(),
  id: (json['id'] as num).toInt(),
  country: json['country'] as String,
  sunrise: (json['sunrise'] as num).toInt(),
  sunset: (json['sunset'] as num).toInt(),
);

Map<String, dynamic> _$SysModelToJson(_SysModel instance) => <String, dynamic>{
  'type': instance.type,
  'id': instance.id,
  'country': instance.country,
  'sunrise': instance.sunrise,
  'sunset': instance.sunset,
};

_WeatherModel _$WeatherModelFromJson(Map<String, dynamic> json) =>
    _WeatherModel(
      id: (json['id'] as num).toInt(),
      main: json['main'] as String,
      description: json['description'] as String,
      icon: json['icon'] as String,
    );

Map<String, dynamic> _$WeatherModelToJson(_WeatherModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'main': instance.main,
      'description': instance.description,
      'icon': instance.icon,
    };

_WindModel _$WindModelFromJson(Map<String, dynamic> json) => _WindModel(
  speed: (json['speed'] as num).toDouble(),
  deg: (json['deg'] as num).toInt(),
  gust: (json['gust'] as num?)?.toDouble(),
);

Map<String, dynamic> _$WindModelToJson(_WindModel instance) =>
    <String, dynamic>{
      'speed': instance.speed,
      'deg': instance.deg,
      'gust': instance.gust,
    };
