// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'weather_summary.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$WeatherSummary {

/// Temperature in Celsius
 double get tempC;/// Feels like temperature in Celsius
 double get feelsLikeC;/// OpenWeatherMap condition ID (e.g., 200 for thunderstorm, 800 for clear)
 int get conditionId;/// Weather main group (e.g., "Rain", "Clear", "Clouds")
 String get main;/// Detailed weather description (e.g., "light rain", "clear sky")
 String get description;/// OpenWeatherMap icon code (e.g., "10d", "01n") - d=day, n=night
 String get iconCode;/// City/location name
 String get locationName;/// Unix timestamp of weather data
 int get timestamp;/// Wind speed in m/s
 double get windSpeed;/// Humidity percentage
 int get humidity;/// Rainfall in last hour (mm), nullable
 double? get rain1h;/// Cloud coverage percentage
 int get clouds;
/// Create a copy of WeatherSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WeatherSummaryCopyWith<WeatherSummary> get copyWith => _$WeatherSummaryCopyWithImpl<WeatherSummary>(this as WeatherSummary, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WeatherSummary&&(identical(other.tempC, tempC) || other.tempC == tempC)&&(identical(other.feelsLikeC, feelsLikeC) || other.feelsLikeC == feelsLikeC)&&(identical(other.conditionId, conditionId) || other.conditionId == conditionId)&&(identical(other.main, main) || other.main == main)&&(identical(other.description, description) || other.description == description)&&(identical(other.iconCode, iconCode) || other.iconCode == iconCode)&&(identical(other.locationName, locationName) || other.locationName == locationName)&&(identical(other.timestamp, timestamp) || other.timestamp == timestamp)&&(identical(other.windSpeed, windSpeed) || other.windSpeed == windSpeed)&&(identical(other.humidity, humidity) || other.humidity == humidity)&&(identical(other.rain1h, rain1h) || other.rain1h == rain1h)&&(identical(other.clouds, clouds) || other.clouds == clouds));
}


@override
int get hashCode => Object.hash(runtimeType,tempC,feelsLikeC,conditionId,main,description,iconCode,locationName,timestamp,windSpeed,humidity,rain1h,clouds);

@override
String toString() {
  return 'WeatherSummary(tempC: $tempC, feelsLikeC: $feelsLikeC, conditionId: $conditionId, main: $main, description: $description, iconCode: $iconCode, locationName: $locationName, timestamp: $timestamp, windSpeed: $windSpeed, humidity: $humidity, rain1h: $rain1h, clouds: $clouds)';
}


}

/// @nodoc
abstract mixin class $WeatherSummaryCopyWith<$Res>  {
  factory $WeatherSummaryCopyWith(WeatherSummary value, $Res Function(WeatherSummary) _then) = _$WeatherSummaryCopyWithImpl;
@useResult
$Res call({
 double tempC, double feelsLikeC, int conditionId, String main, String description, String iconCode, String locationName, int timestamp, double windSpeed, int humidity, double? rain1h, int clouds
});




}
/// @nodoc
class _$WeatherSummaryCopyWithImpl<$Res>
    implements $WeatherSummaryCopyWith<$Res> {
  _$WeatherSummaryCopyWithImpl(this._self, this._then);

  final WeatherSummary _self;
  final $Res Function(WeatherSummary) _then;

/// Create a copy of WeatherSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? tempC = null,Object? feelsLikeC = null,Object? conditionId = null,Object? main = null,Object? description = null,Object? iconCode = null,Object? locationName = null,Object? timestamp = null,Object? windSpeed = null,Object? humidity = null,Object? rain1h = freezed,Object? clouds = null,}) {
  return _then(_self.copyWith(
tempC: null == tempC ? _self.tempC : tempC // ignore: cast_nullable_to_non_nullable
as double,feelsLikeC: null == feelsLikeC ? _self.feelsLikeC : feelsLikeC // ignore: cast_nullable_to_non_nullable
as double,conditionId: null == conditionId ? _self.conditionId : conditionId // ignore: cast_nullable_to_non_nullable
as int,main: null == main ? _self.main : main // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,iconCode: null == iconCode ? _self.iconCode : iconCode // ignore: cast_nullable_to_non_nullable
as String,locationName: null == locationName ? _self.locationName : locationName // ignore: cast_nullable_to_non_nullable
as String,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as int,windSpeed: null == windSpeed ? _self.windSpeed : windSpeed // ignore: cast_nullable_to_non_nullable
as double,humidity: null == humidity ? _self.humidity : humidity // ignore: cast_nullable_to_non_nullable
as int,rain1h: freezed == rain1h ? _self.rain1h : rain1h // ignore: cast_nullable_to_non_nullable
as double?,clouds: null == clouds ? _self.clouds : clouds // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [WeatherSummary].
extension WeatherSummaryPatterns on WeatherSummary {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WeatherSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WeatherSummary() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WeatherSummary value)  $default,){
final _that = this;
switch (_that) {
case _WeatherSummary():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WeatherSummary value)?  $default,){
final _that = this;
switch (_that) {
case _WeatherSummary() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double tempC,  double feelsLikeC,  int conditionId,  String main,  String description,  String iconCode,  String locationName,  int timestamp,  double windSpeed,  int humidity,  double? rain1h,  int clouds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WeatherSummary() when $default != null:
return $default(_that.tempC,_that.feelsLikeC,_that.conditionId,_that.main,_that.description,_that.iconCode,_that.locationName,_that.timestamp,_that.windSpeed,_that.humidity,_that.rain1h,_that.clouds);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double tempC,  double feelsLikeC,  int conditionId,  String main,  String description,  String iconCode,  String locationName,  int timestamp,  double windSpeed,  int humidity,  double? rain1h,  int clouds)  $default,) {final _that = this;
switch (_that) {
case _WeatherSummary():
return $default(_that.tempC,_that.feelsLikeC,_that.conditionId,_that.main,_that.description,_that.iconCode,_that.locationName,_that.timestamp,_that.windSpeed,_that.humidity,_that.rain1h,_that.clouds);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double tempC,  double feelsLikeC,  int conditionId,  String main,  String description,  String iconCode,  String locationName,  int timestamp,  double windSpeed,  int humidity,  double? rain1h,  int clouds)?  $default,) {final _that = this;
switch (_that) {
case _WeatherSummary() when $default != null:
return $default(_that.tempC,_that.feelsLikeC,_that.conditionId,_that.main,_that.description,_that.iconCode,_that.locationName,_that.timestamp,_that.windSpeed,_that.humidity,_that.rain1h,_that.clouds);case _:
  return null;

}
}

}

/// @nodoc


class _WeatherSummary implements WeatherSummary {
  const _WeatherSummary({required this.tempC, required this.feelsLikeC, required this.conditionId, required this.main, required this.description, required this.iconCode, required this.locationName, required this.timestamp, required this.windSpeed, required this.humidity, this.rain1h, required this.clouds});
  

/// Temperature in Celsius
@override final  double tempC;
/// Feels like temperature in Celsius
@override final  double feelsLikeC;
/// OpenWeatherMap condition ID (e.g., 200 for thunderstorm, 800 for clear)
@override final  int conditionId;
/// Weather main group (e.g., "Rain", "Clear", "Clouds")
@override final  String main;
/// Detailed weather description (e.g., "light rain", "clear sky")
@override final  String description;
/// OpenWeatherMap icon code (e.g., "10d", "01n") - d=day, n=night
@override final  String iconCode;
/// City/location name
@override final  String locationName;
/// Unix timestamp of weather data
@override final  int timestamp;
/// Wind speed in m/s
@override final  double windSpeed;
/// Humidity percentage
@override final  int humidity;
/// Rainfall in last hour (mm), nullable
@override final  double? rain1h;
/// Cloud coverage percentage
@override final  int clouds;

/// Create a copy of WeatherSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WeatherSummaryCopyWith<_WeatherSummary> get copyWith => __$WeatherSummaryCopyWithImpl<_WeatherSummary>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WeatherSummary&&(identical(other.tempC, tempC) || other.tempC == tempC)&&(identical(other.feelsLikeC, feelsLikeC) || other.feelsLikeC == feelsLikeC)&&(identical(other.conditionId, conditionId) || other.conditionId == conditionId)&&(identical(other.main, main) || other.main == main)&&(identical(other.description, description) || other.description == description)&&(identical(other.iconCode, iconCode) || other.iconCode == iconCode)&&(identical(other.locationName, locationName) || other.locationName == locationName)&&(identical(other.timestamp, timestamp) || other.timestamp == timestamp)&&(identical(other.windSpeed, windSpeed) || other.windSpeed == windSpeed)&&(identical(other.humidity, humidity) || other.humidity == humidity)&&(identical(other.rain1h, rain1h) || other.rain1h == rain1h)&&(identical(other.clouds, clouds) || other.clouds == clouds));
}


@override
int get hashCode => Object.hash(runtimeType,tempC,feelsLikeC,conditionId,main,description,iconCode,locationName,timestamp,windSpeed,humidity,rain1h,clouds);

@override
String toString() {
  return 'WeatherSummary(tempC: $tempC, feelsLikeC: $feelsLikeC, conditionId: $conditionId, main: $main, description: $description, iconCode: $iconCode, locationName: $locationName, timestamp: $timestamp, windSpeed: $windSpeed, humidity: $humidity, rain1h: $rain1h, clouds: $clouds)';
}


}

/// @nodoc
abstract mixin class _$WeatherSummaryCopyWith<$Res> implements $WeatherSummaryCopyWith<$Res> {
  factory _$WeatherSummaryCopyWith(_WeatherSummary value, $Res Function(_WeatherSummary) _then) = __$WeatherSummaryCopyWithImpl;
@override @useResult
$Res call({
 double tempC, double feelsLikeC, int conditionId, String main, String description, String iconCode, String locationName, int timestamp, double windSpeed, int humidity, double? rain1h, int clouds
});




}
/// @nodoc
class __$WeatherSummaryCopyWithImpl<$Res>
    implements _$WeatherSummaryCopyWith<$Res> {
  __$WeatherSummaryCopyWithImpl(this._self, this._then);

  final _WeatherSummary _self;
  final $Res Function(_WeatherSummary) _then;

/// Create a copy of WeatherSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? tempC = null,Object? feelsLikeC = null,Object? conditionId = null,Object? main = null,Object? description = null,Object? iconCode = null,Object? locationName = null,Object? timestamp = null,Object? windSpeed = null,Object? humidity = null,Object? rain1h = freezed,Object? clouds = null,}) {
  return _then(_WeatherSummary(
tempC: null == tempC ? _self.tempC : tempC // ignore: cast_nullable_to_non_nullable
as double,feelsLikeC: null == feelsLikeC ? _self.feelsLikeC : feelsLikeC // ignore: cast_nullable_to_non_nullable
as double,conditionId: null == conditionId ? _self.conditionId : conditionId // ignore: cast_nullable_to_non_nullable
as int,main: null == main ? _self.main : main // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,iconCode: null == iconCode ? _self.iconCode : iconCode // ignore: cast_nullable_to_non_nullable
as String,locationName: null == locationName ? _self.locationName : locationName // ignore: cast_nullable_to_non_nullable
as String,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as int,windSpeed: null == windSpeed ? _self.windSpeed : windSpeed // ignore: cast_nullable_to_non_nullable
as double,humidity: null == humidity ? _self.humidity : humidity // ignore: cast_nullable_to_non_nullable
as int,rain1h: freezed == rain1h ? _self.rain1h : rain1h // ignore: cast_nullable_to_non_nullable
as double?,clouds: null == clouds ? _self.clouds : clouds // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
