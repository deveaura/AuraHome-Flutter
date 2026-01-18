// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'geolocation_weather_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GeolocationWeatherModel implements DiagnosticableTreeMixin {

 CoordModel get coord; List<WeatherModel> get weather; String get base; MainModel get main; int get visibility; WindModel get wind; RainModel? get rain; CloudsModel get clouds; int get dt; SysModel get sys; int get timezone; int get id; String get name; int get cod;
/// Create a copy of GeolocationWeatherModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GeolocationWeatherModelCopyWith<GeolocationWeatherModel> get copyWith => _$GeolocationWeatherModelCopyWithImpl<GeolocationWeatherModel>(this as GeolocationWeatherModel, _$identity);

  /// Serializes this GeolocationWeatherModel to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'GeolocationWeatherModel'))
    ..add(DiagnosticsProperty('coord', coord))..add(DiagnosticsProperty('weather', weather))..add(DiagnosticsProperty('base', base))..add(DiagnosticsProperty('main', main))..add(DiagnosticsProperty('visibility', visibility))..add(DiagnosticsProperty('wind', wind))..add(DiagnosticsProperty('rain', rain))..add(DiagnosticsProperty('clouds', clouds))..add(DiagnosticsProperty('dt', dt))..add(DiagnosticsProperty('sys', sys))..add(DiagnosticsProperty('timezone', timezone))..add(DiagnosticsProperty('id', id))..add(DiagnosticsProperty('name', name))..add(DiagnosticsProperty('cod', cod));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GeolocationWeatherModel&&(identical(other.coord, coord) || other.coord == coord)&&const DeepCollectionEquality().equals(other.weather, weather)&&(identical(other.base, base) || other.base == base)&&(identical(other.main, main) || other.main == main)&&(identical(other.visibility, visibility) || other.visibility == visibility)&&(identical(other.wind, wind) || other.wind == wind)&&(identical(other.rain, rain) || other.rain == rain)&&(identical(other.clouds, clouds) || other.clouds == clouds)&&(identical(other.dt, dt) || other.dt == dt)&&(identical(other.sys, sys) || other.sys == sys)&&(identical(other.timezone, timezone) || other.timezone == timezone)&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.cod, cod) || other.cod == cod));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,coord,const DeepCollectionEquality().hash(weather),base,main,visibility,wind,rain,clouds,dt,sys,timezone,id,name,cod);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'GeolocationWeatherModel(coord: $coord, weather: $weather, base: $base, main: $main, visibility: $visibility, wind: $wind, rain: $rain, clouds: $clouds, dt: $dt, sys: $sys, timezone: $timezone, id: $id, name: $name, cod: $cod)';
}


}

/// @nodoc
abstract mixin class $GeolocationWeatherModelCopyWith<$Res>  {
  factory $GeolocationWeatherModelCopyWith(GeolocationWeatherModel value, $Res Function(GeolocationWeatherModel) _then) = _$GeolocationWeatherModelCopyWithImpl;
@useResult
$Res call({
 CoordModel coord, List<WeatherModel> weather, String base, MainModel main, int visibility, WindModel wind, RainModel? rain, CloudsModel clouds, int dt, SysModel sys, int timezone, int id, String name, int cod
});


$CoordModelCopyWith<$Res> get coord;$MainModelCopyWith<$Res> get main;$WindModelCopyWith<$Res> get wind;$RainModelCopyWith<$Res>? get rain;$CloudsModelCopyWith<$Res> get clouds;$SysModelCopyWith<$Res> get sys;

}
/// @nodoc
class _$GeolocationWeatherModelCopyWithImpl<$Res>
    implements $GeolocationWeatherModelCopyWith<$Res> {
  _$GeolocationWeatherModelCopyWithImpl(this._self, this._then);

  final GeolocationWeatherModel _self;
  final $Res Function(GeolocationWeatherModel) _then;

/// Create a copy of GeolocationWeatherModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? coord = null,Object? weather = null,Object? base = null,Object? main = null,Object? visibility = null,Object? wind = null,Object? rain = freezed,Object? clouds = null,Object? dt = null,Object? sys = null,Object? timezone = null,Object? id = null,Object? name = null,Object? cod = null,}) {
  return _then(_self.copyWith(
coord: null == coord ? _self.coord : coord // ignore: cast_nullable_to_non_nullable
as CoordModel,weather: null == weather ? _self.weather : weather // ignore: cast_nullable_to_non_nullable
as List<WeatherModel>,base: null == base ? _self.base : base // ignore: cast_nullable_to_non_nullable
as String,main: null == main ? _self.main : main // ignore: cast_nullable_to_non_nullable
as MainModel,visibility: null == visibility ? _self.visibility : visibility // ignore: cast_nullable_to_non_nullable
as int,wind: null == wind ? _self.wind : wind // ignore: cast_nullable_to_non_nullable
as WindModel,rain: freezed == rain ? _self.rain : rain // ignore: cast_nullable_to_non_nullable
as RainModel?,clouds: null == clouds ? _self.clouds : clouds // ignore: cast_nullable_to_non_nullable
as CloudsModel,dt: null == dt ? _self.dt : dt // ignore: cast_nullable_to_non_nullable
as int,sys: null == sys ? _self.sys : sys // ignore: cast_nullable_to_non_nullable
as SysModel,timezone: null == timezone ? _self.timezone : timezone // ignore: cast_nullable_to_non_nullable
as int,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,cod: null == cod ? _self.cod : cod // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of GeolocationWeatherModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CoordModelCopyWith<$Res> get coord {
  
  return $CoordModelCopyWith<$Res>(_self.coord, (value) {
    return _then(_self.copyWith(coord: value));
  });
}/// Create a copy of GeolocationWeatherModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MainModelCopyWith<$Res> get main {
  
  return $MainModelCopyWith<$Res>(_self.main, (value) {
    return _then(_self.copyWith(main: value));
  });
}/// Create a copy of GeolocationWeatherModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WindModelCopyWith<$Res> get wind {
  
  return $WindModelCopyWith<$Res>(_self.wind, (value) {
    return _then(_self.copyWith(wind: value));
  });
}/// Create a copy of GeolocationWeatherModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RainModelCopyWith<$Res>? get rain {
    if (_self.rain == null) {
    return null;
  }

  return $RainModelCopyWith<$Res>(_self.rain!, (value) {
    return _then(_self.copyWith(rain: value));
  });
}/// Create a copy of GeolocationWeatherModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CloudsModelCopyWith<$Res> get clouds {
  
  return $CloudsModelCopyWith<$Res>(_self.clouds, (value) {
    return _then(_self.copyWith(clouds: value));
  });
}/// Create a copy of GeolocationWeatherModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SysModelCopyWith<$Res> get sys {
  
  return $SysModelCopyWith<$Res>(_self.sys, (value) {
    return _then(_self.copyWith(sys: value));
  });
}
}


/// Adds pattern-matching-related methods to [GeolocationWeatherModel].
extension GeolocationWeatherModelPatterns on GeolocationWeatherModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GeolocationWeatherModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GeolocationWeatherModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GeolocationWeatherModel value)  $default,){
final _that = this;
switch (_that) {
case _GeolocationWeatherModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GeolocationWeatherModel value)?  $default,){
final _that = this;
switch (_that) {
case _GeolocationWeatherModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CoordModel coord,  List<WeatherModel> weather,  String base,  MainModel main,  int visibility,  WindModel wind,  RainModel? rain,  CloudsModel clouds,  int dt,  SysModel sys,  int timezone,  int id,  String name,  int cod)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GeolocationWeatherModel() when $default != null:
return $default(_that.coord,_that.weather,_that.base,_that.main,_that.visibility,_that.wind,_that.rain,_that.clouds,_that.dt,_that.sys,_that.timezone,_that.id,_that.name,_that.cod);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CoordModel coord,  List<WeatherModel> weather,  String base,  MainModel main,  int visibility,  WindModel wind,  RainModel? rain,  CloudsModel clouds,  int dt,  SysModel sys,  int timezone,  int id,  String name,  int cod)  $default,) {final _that = this;
switch (_that) {
case _GeolocationWeatherModel():
return $default(_that.coord,_that.weather,_that.base,_that.main,_that.visibility,_that.wind,_that.rain,_that.clouds,_that.dt,_that.sys,_that.timezone,_that.id,_that.name,_that.cod);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CoordModel coord,  List<WeatherModel> weather,  String base,  MainModel main,  int visibility,  WindModel wind,  RainModel? rain,  CloudsModel clouds,  int dt,  SysModel sys,  int timezone,  int id,  String name,  int cod)?  $default,) {final _that = this;
switch (_that) {
case _GeolocationWeatherModel() when $default != null:
return $default(_that.coord,_that.weather,_that.base,_that.main,_that.visibility,_that.wind,_that.rain,_that.clouds,_that.dt,_that.sys,_that.timezone,_that.id,_that.name,_that.cod);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _GeolocationWeatherModel extends GeolocationWeatherModel with DiagnosticableTreeMixin {
  const _GeolocationWeatherModel({required this.coord, required final  List<WeatherModel> weather, required this.base, required this.main, required this.visibility, required this.wind, this.rain, required this.clouds, required this.dt, required this.sys, required this.timezone, required this.id, required this.name, required this.cod}): _weather = weather,super._();
  factory _GeolocationWeatherModel.fromJson(Map<String, dynamic> json) => _$GeolocationWeatherModelFromJson(json);

@override final  CoordModel coord;
 final  List<WeatherModel> _weather;
@override List<WeatherModel> get weather {
  if (_weather is EqualUnmodifiableListView) return _weather;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_weather);
}

@override final  String base;
@override final  MainModel main;
@override final  int visibility;
@override final  WindModel wind;
@override final  RainModel? rain;
@override final  CloudsModel clouds;
@override final  int dt;
@override final  SysModel sys;
@override final  int timezone;
@override final  int id;
@override final  String name;
@override final  int cod;

/// Create a copy of GeolocationWeatherModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GeolocationWeatherModelCopyWith<_GeolocationWeatherModel> get copyWith => __$GeolocationWeatherModelCopyWithImpl<_GeolocationWeatherModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GeolocationWeatherModelToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'GeolocationWeatherModel'))
    ..add(DiagnosticsProperty('coord', coord))..add(DiagnosticsProperty('weather', weather))..add(DiagnosticsProperty('base', base))..add(DiagnosticsProperty('main', main))..add(DiagnosticsProperty('visibility', visibility))..add(DiagnosticsProperty('wind', wind))..add(DiagnosticsProperty('rain', rain))..add(DiagnosticsProperty('clouds', clouds))..add(DiagnosticsProperty('dt', dt))..add(DiagnosticsProperty('sys', sys))..add(DiagnosticsProperty('timezone', timezone))..add(DiagnosticsProperty('id', id))..add(DiagnosticsProperty('name', name))..add(DiagnosticsProperty('cod', cod));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GeolocationWeatherModel&&(identical(other.coord, coord) || other.coord == coord)&&const DeepCollectionEquality().equals(other._weather, _weather)&&(identical(other.base, base) || other.base == base)&&(identical(other.main, main) || other.main == main)&&(identical(other.visibility, visibility) || other.visibility == visibility)&&(identical(other.wind, wind) || other.wind == wind)&&(identical(other.rain, rain) || other.rain == rain)&&(identical(other.clouds, clouds) || other.clouds == clouds)&&(identical(other.dt, dt) || other.dt == dt)&&(identical(other.sys, sys) || other.sys == sys)&&(identical(other.timezone, timezone) || other.timezone == timezone)&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.cod, cod) || other.cod == cod));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,coord,const DeepCollectionEquality().hash(_weather),base,main,visibility,wind,rain,clouds,dt,sys,timezone,id,name,cod);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'GeolocationWeatherModel(coord: $coord, weather: $weather, base: $base, main: $main, visibility: $visibility, wind: $wind, rain: $rain, clouds: $clouds, dt: $dt, sys: $sys, timezone: $timezone, id: $id, name: $name, cod: $cod)';
}


}

/// @nodoc
abstract mixin class _$GeolocationWeatherModelCopyWith<$Res> implements $GeolocationWeatherModelCopyWith<$Res> {
  factory _$GeolocationWeatherModelCopyWith(_GeolocationWeatherModel value, $Res Function(_GeolocationWeatherModel) _then) = __$GeolocationWeatherModelCopyWithImpl;
@override @useResult
$Res call({
 CoordModel coord, List<WeatherModel> weather, String base, MainModel main, int visibility, WindModel wind, RainModel? rain, CloudsModel clouds, int dt, SysModel sys, int timezone, int id, String name, int cod
});


@override $CoordModelCopyWith<$Res> get coord;@override $MainModelCopyWith<$Res> get main;@override $WindModelCopyWith<$Res> get wind;@override $RainModelCopyWith<$Res>? get rain;@override $CloudsModelCopyWith<$Res> get clouds;@override $SysModelCopyWith<$Res> get sys;

}
/// @nodoc
class __$GeolocationWeatherModelCopyWithImpl<$Res>
    implements _$GeolocationWeatherModelCopyWith<$Res> {
  __$GeolocationWeatherModelCopyWithImpl(this._self, this._then);

  final _GeolocationWeatherModel _self;
  final $Res Function(_GeolocationWeatherModel) _then;

/// Create a copy of GeolocationWeatherModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? coord = null,Object? weather = null,Object? base = null,Object? main = null,Object? visibility = null,Object? wind = null,Object? rain = freezed,Object? clouds = null,Object? dt = null,Object? sys = null,Object? timezone = null,Object? id = null,Object? name = null,Object? cod = null,}) {
  return _then(_GeolocationWeatherModel(
coord: null == coord ? _self.coord : coord // ignore: cast_nullable_to_non_nullable
as CoordModel,weather: null == weather ? _self._weather : weather // ignore: cast_nullable_to_non_nullable
as List<WeatherModel>,base: null == base ? _self.base : base // ignore: cast_nullable_to_non_nullable
as String,main: null == main ? _self.main : main // ignore: cast_nullable_to_non_nullable
as MainModel,visibility: null == visibility ? _self.visibility : visibility // ignore: cast_nullable_to_non_nullable
as int,wind: null == wind ? _self.wind : wind // ignore: cast_nullable_to_non_nullable
as WindModel,rain: freezed == rain ? _self.rain : rain // ignore: cast_nullable_to_non_nullable
as RainModel?,clouds: null == clouds ? _self.clouds : clouds // ignore: cast_nullable_to_non_nullable
as CloudsModel,dt: null == dt ? _self.dt : dt // ignore: cast_nullable_to_non_nullable
as int,sys: null == sys ? _self.sys : sys // ignore: cast_nullable_to_non_nullable
as SysModel,timezone: null == timezone ? _self.timezone : timezone // ignore: cast_nullable_to_non_nullable
as int,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,cod: null == cod ? _self.cod : cod // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of GeolocationWeatherModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CoordModelCopyWith<$Res> get coord {
  
  return $CoordModelCopyWith<$Res>(_self.coord, (value) {
    return _then(_self.copyWith(coord: value));
  });
}/// Create a copy of GeolocationWeatherModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MainModelCopyWith<$Res> get main {
  
  return $MainModelCopyWith<$Res>(_self.main, (value) {
    return _then(_self.copyWith(main: value));
  });
}/// Create a copy of GeolocationWeatherModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WindModelCopyWith<$Res> get wind {
  
  return $WindModelCopyWith<$Res>(_self.wind, (value) {
    return _then(_self.copyWith(wind: value));
  });
}/// Create a copy of GeolocationWeatherModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RainModelCopyWith<$Res>? get rain {
    if (_self.rain == null) {
    return null;
  }

  return $RainModelCopyWith<$Res>(_self.rain!, (value) {
    return _then(_self.copyWith(rain: value));
  });
}/// Create a copy of GeolocationWeatherModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CloudsModelCopyWith<$Res> get clouds {
  
  return $CloudsModelCopyWith<$Res>(_self.clouds, (value) {
    return _then(_self.copyWith(clouds: value));
  });
}/// Create a copy of GeolocationWeatherModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SysModelCopyWith<$Res> get sys {
  
  return $SysModelCopyWith<$Res>(_self.sys, (value) {
    return _then(_self.copyWith(sys: value));
  });
}
}


/// @nodoc
mixin _$CloudsModel implements DiagnosticableTreeMixin {

 int get all;
/// Create a copy of CloudsModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CloudsModelCopyWith<CloudsModel> get copyWith => _$CloudsModelCopyWithImpl<CloudsModel>(this as CloudsModel, _$identity);

  /// Serializes this CloudsModel to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'CloudsModel'))
    ..add(DiagnosticsProperty('all', all));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CloudsModel&&(identical(other.all, all) || other.all == all));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,all);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'CloudsModel(all: $all)';
}


}

/// @nodoc
abstract mixin class $CloudsModelCopyWith<$Res>  {
  factory $CloudsModelCopyWith(CloudsModel value, $Res Function(CloudsModel) _then) = _$CloudsModelCopyWithImpl;
@useResult
$Res call({
 int all
});




}
/// @nodoc
class _$CloudsModelCopyWithImpl<$Res>
    implements $CloudsModelCopyWith<$Res> {
  _$CloudsModelCopyWithImpl(this._self, this._then);

  final CloudsModel _self;
  final $Res Function(CloudsModel) _then;

/// Create a copy of CloudsModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? all = null,}) {
  return _then(_self.copyWith(
all: null == all ? _self.all : all // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [CloudsModel].
extension CloudsModelPatterns on CloudsModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CloudsModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CloudsModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CloudsModel value)  $default,){
final _that = this;
switch (_that) {
case _CloudsModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CloudsModel value)?  $default,){
final _that = this;
switch (_that) {
case _CloudsModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int all)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CloudsModel() when $default != null:
return $default(_that.all);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int all)  $default,) {final _that = this;
switch (_that) {
case _CloudsModel():
return $default(_that.all);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int all)?  $default,) {final _that = this;
switch (_that) {
case _CloudsModel() when $default != null:
return $default(_that.all);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CloudsModel extends CloudsModel with DiagnosticableTreeMixin {
  const _CloudsModel({required this.all}): super._();
  factory _CloudsModel.fromJson(Map<String, dynamic> json) => _$CloudsModelFromJson(json);

@override final  int all;

/// Create a copy of CloudsModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CloudsModelCopyWith<_CloudsModel> get copyWith => __$CloudsModelCopyWithImpl<_CloudsModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CloudsModelToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'CloudsModel'))
    ..add(DiagnosticsProperty('all', all));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CloudsModel&&(identical(other.all, all) || other.all == all));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,all);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'CloudsModel(all: $all)';
}


}

/// @nodoc
abstract mixin class _$CloudsModelCopyWith<$Res> implements $CloudsModelCopyWith<$Res> {
  factory _$CloudsModelCopyWith(_CloudsModel value, $Res Function(_CloudsModel) _then) = __$CloudsModelCopyWithImpl;
@override @useResult
$Res call({
 int all
});




}
/// @nodoc
class __$CloudsModelCopyWithImpl<$Res>
    implements _$CloudsModelCopyWith<$Res> {
  __$CloudsModelCopyWithImpl(this._self, this._then);

  final _CloudsModel _self;
  final $Res Function(_CloudsModel) _then;

/// Create a copy of CloudsModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? all = null,}) {
  return _then(_CloudsModel(
all: null == all ? _self.all : all // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$CoordModel implements DiagnosticableTreeMixin {

 double get lon; double get lat;
/// Create a copy of CoordModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CoordModelCopyWith<CoordModel> get copyWith => _$CoordModelCopyWithImpl<CoordModel>(this as CoordModel, _$identity);

  /// Serializes this CoordModel to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'CoordModel'))
    ..add(DiagnosticsProperty('lon', lon))..add(DiagnosticsProperty('lat', lat));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CoordModel&&(identical(other.lon, lon) || other.lon == lon)&&(identical(other.lat, lat) || other.lat == lat));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,lon,lat);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'CoordModel(lon: $lon, lat: $lat)';
}


}

/// @nodoc
abstract mixin class $CoordModelCopyWith<$Res>  {
  factory $CoordModelCopyWith(CoordModel value, $Res Function(CoordModel) _then) = _$CoordModelCopyWithImpl;
@useResult
$Res call({
 double lon, double lat
});




}
/// @nodoc
class _$CoordModelCopyWithImpl<$Res>
    implements $CoordModelCopyWith<$Res> {
  _$CoordModelCopyWithImpl(this._self, this._then);

  final CoordModel _self;
  final $Res Function(CoordModel) _then;

/// Create a copy of CoordModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? lon = null,Object? lat = null,}) {
  return _then(_self.copyWith(
lon: null == lon ? _self.lon : lon // ignore: cast_nullable_to_non_nullable
as double,lat: null == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [CoordModel].
extension CoordModelPatterns on CoordModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CoordModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CoordModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CoordModel value)  $default,){
final _that = this;
switch (_that) {
case _CoordModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CoordModel value)?  $default,){
final _that = this;
switch (_that) {
case _CoordModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double lon,  double lat)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CoordModel() when $default != null:
return $default(_that.lon,_that.lat);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double lon,  double lat)  $default,) {final _that = this;
switch (_that) {
case _CoordModel():
return $default(_that.lon,_that.lat);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double lon,  double lat)?  $default,) {final _that = this;
switch (_that) {
case _CoordModel() when $default != null:
return $default(_that.lon,_that.lat);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CoordModel extends CoordModel with DiagnosticableTreeMixin {
  const _CoordModel({required this.lon, required this.lat}): super._();
  factory _CoordModel.fromJson(Map<String, dynamic> json) => _$CoordModelFromJson(json);

@override final  double lon;
@override final  double lat;

/// Create a copy of CoordModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CoordModelCopyWith<_CoordModel> get copyWith => __$CoordModelCopyWithImpl<_CoordModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CoordModelToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'CoordModel'))
    ..add(DiagnosticsProperty('lon', lon))..add(DiagnosticsProperty('lat', lat));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CoordModel&&(identical(other.lon, lon) || other.lon == lon)&&(identical(other.lat, lat) || other.lat == lat));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,lon,lat);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'CoordModel(lon: $lon, lat: $lat)';
}


}

/// @nodoc
abstract mixin class _$CoordModelCopyWith<$Res> implements $CoordModelCopyWith<$Res> {
  factory _$CoordModelCopyWith(_CoordModel value, $Res Function(_CoordModel) _then) = __$CoordModelCopyWithImpl;
@override @useResult
$Res call({
 double lon, double lat
});




}
/// @nodoc
class __$CoordModelCopyWithImpl<$Res>
    implements _$CoordModelCopyWith<$Res> {
  __$CoordModelCopyWithImpl(this._self, this._then);

  final _CoordModel _self;
  final $Res Function(_CoordModel) _then;

/// Create a copy of CoordModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? lon = null,Object? lat = null,}) {
  return _then(_CoordModel(
lon: null == lon ? _self.lon : lon // ignore: cast_nullable_to_non_nullable
as double,lat: null == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$MainModel implements DiagnosticableTreeMixin {

 double get temp; double get feelsLike; double get tempMin; double get tempMax; int get pressure; int get humidity; int get seaLevel; int get grndLevel;
/// Create a copy of MainModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MainModelCopyWith<MainModel> get copyWith => _$MainModelCopyWithImpl<MainModel>(this as MainModel, _$identity);

  /// Serializes this MainModel to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'MainModel'))
    ..add(DiagnosticsProperty('temp', temp))..add(DiagnosticsProperty('feelsLike', feelsLike))..add(DiagnosticsProperty('tempMin', tempMin))..add(DiagnosticsProperty('tempMax', tempMax))..add(DiagnosticsProperty('pressure', pressure))..add(DiagnosticsProperty('humidity', humidity))..add(DiagnosticsProperty('seaLevel', seaLevel))..add(DiagnosticsProperty('grndLevel', grndLevel));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MainModel&&(identical(other.temp, temp) || other.temp == temp)&&(identical(other.feelsLike, feelsLike) || other.feelsLike == feelsLike)&&(identical(other.tempMin, tempMin) || other.tempMin == tempMin)&&(identical(other.tempMax, tempMax) || other.tempMax == tempMax)&&(identical(other.pressure, pressure) || other.pressure == pressure)&&(identical(other.humidity, humidity) || other.humidity == humidity)&&(identical(other.seaLevel, seaLevel) || other.seaLevel == seaLevel)&&(identical(other.grndLevel, grndLevel) || other.grndLevel == grndLevel));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,temp,feelsLike,tempMin,tempMax,pressure,humidity,seaLevel,grndLevel);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'MainModel(temp: $temp, feelsLike: $feelsLike, tempMin: $tempMin, tempMax: $tempMax, pressure: $pressure, humidity: $humidity, seaLevel: $seaLevel, grndLevel: $grndLevel)';
}


}

/// @nodoc
abstract mixin class $MainModelCopyWith<$Res>  {
  factory $MainModelCopyWith(MainModel value, $Res Function(MainModel) _then) = _$MainModelCopyWithImpl;
@useResult
$Res call({
 double temp, double feelsLike, double tempMin, double tempMax, int pressure, int humidity, int seaLevel, int grndLevel
});




}
/// @nodoc
class _$MainModelCopyWithImpl<$Res>
    implements $MainModelCopyWith<$Res> {
  _$MainModelCopyWithImpl(this._self, this._then);

  final MainModel _self;
  final $Res Function(MainModel) _then;

/// Create a copy of MainModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? temp = null,Object? feelsLike = null,Object? tempMin = null,Object? tempMax = null,Object? pressure = null,Object? humidity = null,Object? seaLevel = null,Object? grndLevel = null,}) {
  return _then(_self.copyWith(
temp: null == temp ? _self.temp : temp // ignore: cast_nullable_to_non_nullable
as double,feelsLike: null == feelsLike ? _self.feelsLike : feelsLike // ignore: cast_nullable_to_non_nullable
as double,tempMin: null == tempMin ? _self.tempMin : tempMin // ignore: cast_nullable_to_non_nullable
as double,tempMax: null == tempMax ? _self.tempMax : tempMax // ignore: cast_nullable_to_non_nullable
as double,pressure: null == pressure ? _self.pressure : pressure // ignore: cast_nullable_to_non_nullable
as int,humidity: null == humidity ? _self.humidity : humidity // ignore: cast_nullable_to_non_nullable
as int,seaLevel: null == seaLevel ? _self.seaLevel : seaLevel // ignore: cast_nullable_to_non_nullable
as int,grndLevel: null == grndLevel ? _self.grndLevel : grndLevel // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [MainModel].
extension MainModelPatterns on MainModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MainModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MainModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MainModel value)  $default,){
final _that = this;
switch (_that) {
case _MainModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MainModel value)?  $default,){
final _that = this;
switch (_that) {
case _MainModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double temp,  double feelsLike,  double tempMin,  double tempMax,  int pressure,  int humidity,  int seaLevel,  int grndLevel)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MainModel() when $default != null:
return $default(_that.temp,_that.feelsLike,_that.tempMin,_that.tempMax,_that.pressure,_that.humidity,_that.seaLevel,_that.grndLevel);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double temp,  double feelsLike,  double tempMin,  double tempMax,  int pressure,  int humidity,  int seaLevel,  int grndLevel)  $default,) {final _that = this;
switch (_that) {
case _MainModel():
return $default(_that.temp,_that.feelsLike,_that.tempMin,_that.tempMax,_that.pressure,_that.humidity,_that.seaLevel,_that.grndLevel);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double temp,  double feelsLike,  double tempMin,  double tempMax,  int pressure,  int humidity,  int seaLevel,  int grndLevel)?  $default,) {final _that = this;
switch (_that) {
case _MainModel() when $default != null:
return $default(_that.temp,_that.feelsLike,_that.tempMin,_that.tempMax,_that.pressure,_that.humidity,_that.seaLevel,_that.grndLevel);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MainModel extends MainModel with DiagnosticableTreeMixin {
  const _MainModel({required this.temp, required this.feelsLike, required this.tempMin, required this.tempMax, required this.pressure, required this.humidity, required this.seaLevel, required this.grndLevel}): super._();
  factory _MainModel.fromJson(Map<String, dynamic> json) => _$MainModelFromJson(json);

@override final  double temp;
@override final  double feelsLike;
@override final  double tempMin;
@override final  double tempMax;
@override final  int pressure;
@override final  int humidity;
@override final  int seaLevel;
@override final  int grndLevel;

/// Create a copy of MainModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MainModelCopyWith<_MainModel> get copyWith => __$MainModelCopyWithImpl<_MainModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MainModelToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'MainModel'))
    ..add(DiagnosticsProperty('temp', temp))..add(DiagnosticsProperty('feelsLike', feelsLike))..add(DiagnosticsProperty('tempMin', tempMin))..add(DiagnosticsProperty('tempMax', tempMax))..add(DiagnosticsProperty('pressure', pressure))..add(DiagnosticsProperty('humidity', humidity))..add(DiagnosticsProperty('seaLevel', seaLevel))..add(DiagnosticsProperty('grndLevel', grndLevel));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MainModel&&(identical(other.temp, temp) || other.temp == temp)&&(identical(other.feelsLike, feelsLike) || other.feelsLike == feelsLike)&&(identical(other.tempMin, tempMin) || other.tempMin == tempMin)&&(identical(other.tempMax, tempMax) || other.tempMax == tempMax)&&(identical(other.pressure, pressure) || other.pressure == pressure)&&(identical(other.humidity, humidity) || other.humidity == humidity)&&(identical(other.seaLevel, seaLevel) || other.seaLevel == seaLevel)&&(identical(other.grndLevel, grndLevel) || other.grndLevel == grndLevel));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,temp,feelsLike,tempMin,tempMax,pressure,humidity,seaLevel,grndLevel);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'MainModel(temp: $temp, feelsLike: $feelsLike, tempMin: $tempMin, tempMax: $tempMax, pressure: $pressure, humidity: $humidity, seaLevel: $seaLevel, grndLevel: $grndLevel)';
}


}

/// @nodoc
abstract mixin class _$MainModelCopyWith<$Res> implements $MainModelCopyWith<$Res> {
  factory _$MainModelCopyWith(_MainModel value, $Res Function(_MainModel) _then) = __$MainModelCopyWithImpl;
@override @useResult
$Res call({
 double temp, double feelsLike, double tempMin, double tempMax, int pressure, int humidity, int seaLevel, int grndLevel
});




}
/// @nodoc
class __$MainModelCopyWithImpl<$Res>
    implements _$MainModelCopyWith<$Res> {
  __$MainModelCopyWithImpl(this._self, this._then);

  final _MainModel _self;
  final $Res Function(_MainModel) _then;

/// Create a copy of MainModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? temp = null,Object? feelsLike = null,Object? tempMin = null,Object? tempMax = null,Object? pressure = null,Object? humidity = null,Object? seaLevel = null,Object? grndLevel = null,}) {
  return _then(_MainModel(
temp: null == temp ? _self.temp : temp // ignore: cast_nullable_to_non_nullable
as double,feelsLike: null == feelsLike ? _self.feelsLike : feelsLike // ignore: cast_nullable_to_non_nullable
as double,tempMin: null == tempMin ? _self.tempMin : tempMin // ignore: cast_nullable_to_non_nullable
as double,tempMax: null == tempMax ? _self.tempMax : tempMax // ignore: cast_nullable_to_non_nullable
as double,pressure: null == pressure ? _self.pressure : pressure // ignore: cast_nullable_to_non_nullable
as int,humidity: null == humidity ? _self.humidity : humidity // ignore: cast_nullable_to_non_nullable
as int,seaLevel: null == seaLevel ? _self.seaLevel : seaLevel // ignore: cast_nullable_to_non_nullable
as int,grndLevel: null == grndLevel ? _self.grndLevel : grndLevel // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$RainModel implements DiagnosticableTreeMixin {

@JsonKey(name: '1h') double get oneHour;
/// Create a copy of RainModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RainModelCopyWith<RainModel> get copyWith => _$RainModelCopyWithImpl<RainModel>(this as RainModel, _$identity);

  /// Serializes this RainModel to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'RainModel'))
    ..add(DiagnosticsProperty('oneHour', oneHour));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RainModel&&(identical(other.oneHour, oneHour) || other.oneHour == oneHour));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,oneHour);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'RainModel(oneHour: $oneHour)';
}


}

/// @nodoc
abstract mixin class $RainModelCopyWith<$Res>  {
  factory $RainModelCopyWith(RainModel value, $Res Function(RainModel) _then) = _$RainModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: '1h') double oneHour
});




}
/// @nodoc
class _$RainModelCopyWithImpl<$Res>
    implements $RainModelCopyWith<$Res> {
  _$RainModelCopyWithImpl(this._self, this._then);

  final RainModel _self;
  final $Res Function(RainModel) _then;

/// Create a copy of RainModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? oneHour = null,}) {
  return _then(_self.copyWith(
oneHour: null == oneHour ? _self.oneHour : oneHour // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [RainModel].
extension RainModelPatterns on RainModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RainModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RainModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RainModel value)  $default,){
final _that = this;
switch (_that) {
case _RainModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RainModel value)?  $default,){
final _that = this;
switch (_that) {
case _RainModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: '1h')  double oneHour)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RainModel() when $default != null:
return $default(_that.oneHour);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: '1h')  double oneHour)  $default,) {final _that = this;
switch (_that) {
case _RainModel():
return $default(_that.oneHour);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: '1h')  double oneHour)?  $default,) {final _that = this;
switch (_that) {
case _RainModel() when $default != null:
return $default(_that.oneHour);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RainModel extends RainModel with DiagnosticableTreeMixin {
  const _RainModel({@JsonKey(name: '1h') required this.oneHour}): super._();
  factory _RainModel.fromJson(Map<String, dynamic> json) => _$RainModelFromJson(json);

@override@JsonKey(name: '1h') final  double oneHour;

/// Create a copy of RainModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RainModelCopyWith<_RainModel> get copyWith => __$RainModelCopyWithImpl<_RainModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RainModelToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'RainModel'))
    ..add(DiagnosticsProperty('oneHour', oneHour));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RainModel&&(identical(other.oneHour, oneHour) || other.oneHour == oneHour));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,oneHour);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'RainModel(oneHour: $oneHour)';
}


}

/// @nodoc
abstract mixin class _$RainModelCopyWith<$Res> implements $RainModelCopyWith<$Res> {
  factory _$RainModelCopyWith(_RainModel value, $Res Function(_RainModel) _then) = __$RainModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: '1h') double oneHour
});




}
/// @nodoc
class __$RainModelCopyWithImpl<$Res>
    implements _$RainModelCopyWith<$Res> {
  __$RainModelCopyWithImpl(this._self, this._then);

  final _RainModel _self;
  final $Res Function(_RainModel) _then;

/// Create a copy of RainModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? oneHour = null,}) {
  return _then(_RainModel(
oneHour: null == oneHour ? _self.oneHour : oneHour // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$SysModel implements DiagnosticableTreeMixin {

 int get type; int get id; String get country; int get sunrise; int get sunset;
/// Create a copy of SysModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SysModelCopyWith<SysModel> get copyWith => _$SysModelCopyWithImpl<SysModel>(this as SysModel, _$identity);

  /// Serializes this SysModel to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'SysModel'))
    ..add(DiagnosticsProperty('type', type))..add(DiagnosticsProperty('id', id))..add(DiagnosticsProperty('country', country))..add(DiagnosticsProperty('sunrise', sunrise))..add(DiagnosticsProperty('sunset', sunset));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SysModel&&(identical(other.type, type) || other.type == type)&&(identical(other.id, id) || other.id == id)&&(identical(other.country, country) || other.country == country)&&(identical(other.sunrise, sunrise) || other.sunrise == sunrise)&&(identical(other.sunset, sunset) || other.sunset == sunset));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,type,id,country,sunrise,sunset);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'SysModel(type: $type, id: $id, country: $country, sunrise: $sunrise, sunset: $sunset)';
}


}

/// @nodoc
abstract mixin class $SysModelCopyWith<$Res>  {
  factory $SysModelCopyWith(SysModel value, $Res Function(SysModel) _then) = _$SysModelCopyWithImpl;
@useResult
$Res call({
 int type, int id, String country, int sunrise, int sunset
});




}
/// @nodoc
class _$SysModelCopyWithImpl<$Res>
    implements $SysModelCopyWith<$Res> {
  _$SysModelCopyWithImpl(this._self, this._then);

  final SysModel _self;
  final $Res Function(SysModel) _then;

/// Create a copy of SysModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? type = null,Object? id = null,Object? country = null,Object? sunrise = null,Object? sunset = null,}) {
  return _then(_self.copyWith(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as int,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,country: null == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as String,sunrise: null == sunrise ? _self.sunrise : sunrise // ignore: cast_nullable_to_non_nullable
as int,sunset: null == sunset ? _self.sunset : sunset // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [SysModel].
extension SysModelPatterns on SysModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SysModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SysModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SysModel value)  $default,){
final _that = this;
switch (_that) {
case _SysModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SysModel value)?  $default,){
final _that = this;
switch (_that) {
case _SysModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int type,  int id,  String country,  int sunrise,  int sunset)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SysModel() when $default != null:
return $default(_that.type,_that.id,_that.country,_that.sunrise,_that.sunset);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int type,  int id,  String country,  int sunrise,  int sunset)  $default,) {final _that = this;
switch (_that) {
case _SysModel():
return $default(_that.type,_that.id,_that.country,_that.sunrise,_that.sunset);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int type,  int id,  String country,  int sunrise,  int sunset)?  $default,) {final _that = this;
switch (_that) {
case _SysModel() when $default != null:
return $default(_that.type,_that.id,_that.country,_that.sunrise,_that.sunset);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SysModel extends SysModel with DiagnosticableTreeMixin {
  const _SysModel({required this.type, required this.id, required this.country, required this.sunrise, required this.sunset}): super._();
  factory _SysModel.fromJson(Map<String, dynamic> json) => _$SysModelFromJson(json);

@override final  int type;
@override final  int id;
@override final  String country;
@override final  int sunrise;
@override final  int sunset;

/// Create a copy of SysModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SysModelCopyWith<_SysModel> get copyWith => __$SysModelCopyWithImpl<_SysModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SysModelToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'SysModel'))
    ..add(DiagnosticsProperty('type', type))..add(DiagnosticsProperty('id', id))..add(DiagnosticsProperty('country', country))..add(DiagnosticsProperty('sunrise', sunrise))..add(DiagnosticsProperty('sunset', sunset));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SysModel&&(identical(other.type, type) || other.type == type)&&(identical(other.id, id) || other.id == id)&&(identical(other.country, country) || other.country == country)&&(identical(other.sunrise, sunrise) || other.sunrise == sunrise)&&(identical(other.sunset, sunset) || other.sunset == sunset));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,type,id,country,sunrise,sunset);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'SysModel(type: $type, id: $id, country: $country, sunrise: $sunrise, sunset: $sunset)';
}


}

/// @nodoc
abstract mixin class _$SysModelCopyWith<$Res> implements $SysModelCopyWith<$Res> {
  factory _$SysModelCopyWith(_SysModel value, $Res Function(_SysModel) _then) = __$SysModelCopyWithImpl;
@override @useResult
$Res call({
 int type, int id, String country, int sunrise, int sunset
});




}
/// @nodoc
class __$SysModelCopyWithImpl<$Res>
    implements _$SysModelCopyWith<$Res> {
  __$SysModelCopyWithImpl(this._self, this._then);

  final _SysModel _self;
  final $Res Function(_SysModel) _then;

/// Create a copy of SysModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? type = null,Object? id = null,Object? country = null,Object? sunrise = null,Object? sunset = null,}) {
  return _then(_SysModel(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as int,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,country: null == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as String,sunrise: null == sunrise ? _self.sunrise : sunrise // ignore: cast_nullable_to_non_nullable
as int,sunset: null == sunset ? _self.sunset : sunset // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$WeatherModel implements DiagnosticableTreeMixin {

 int get id; String get main; String get description; String get icon;
/// Create a copy of WeatherModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WeatherModelCopyWith<WeatherModel> get copyWith => _$WeatherModelCopyWithImpl<WeatherModel>(this as WeatherModel, _$identity);

  /// Serializes this WeatherModel to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'WeatherModel'))
    ..add(DiagnosticsProperty('id', id))..add(DiagnosticsProperty('main', main))..add(DiagnosticsProperty('description', description))..add(DiagnosticsProperty('icon', icon));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WeatherModel&&(identical(other.id, id) || other.id == id)&&(identical(other.main, main) || other.main == main)&&(identical(other.description, description) || other.description == description)&&(identical(other.icon, icon) || other.icon == icon));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,main,description,icon);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'WeatherModel(id: $id, main: $main, description: $description, icon: $icon)';
}


}

/// @nodoc
abstract mixin class $WeatherModelCopyWith<$Res>  {
  factory $WeatherModelCopyWith(WeatherModel value, $Res Function(WeatherModel) _then) = _$WeatherModelCopyWithImpl;
@useResult
$Res call({
 int id, String main, String description, String icon
});




}
/// @nodoc
class _$WeatherModelCopyWithImpl<$Res>
    implements $WeatherModelCopyWith<$Res> {
  _$WeatherModelCopyWithImpl(this._self, this._then);

  final WeatherModel _self;
  final $Res Function(WeatherModel) _then;

/// Create a copy of WeatherModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? main = null,Object? description = null,Object? icon = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,main: null == main ? _self.main : main // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [WeatherModel].
extension WeatherModelPatterns on WeatherModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WeatherModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WeatherModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WeatherModel value)  $default,){
final _that = this;
switch (_that) {
case _WeatherModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WeatherModel value)?  $default,){
final _that = this;
switch (_that) {
case _WeatherModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String main,  String description,  String icon)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WeatherModel() when $default != null:
return $default(_that.id,_that.main,_that.description,_that.icon);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String main,  String description,  String icon)  $default,) {final _that = this;
switch (_that) {
case _WeatherModel():
return $default(_that.id,_that.main,_that.description,_that.icon);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String main,  String description,  String icon)?  $default,) {final _that = this;
switch (_that) {
case _WeatherModel() when $default != null:
return $default(_that.id,_that.main,_that.description,_that.icon);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WeatherModel extends WeatherModel with DiagnosticableTreeMixin {
  const _WeatherModel({required this.id, required this.main, required this.description, required this.icon}): super._();
  factory _WeatherModel.fromJson(Map<String, dynamic> json) => _$WeatherModelFromJson(json);

@override final  int id;
@override final  String main;
@override final  String description;
@override final  String icon;

/// Create a copy of WeatherModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WeatherModelCopyWith<_WeatherModel> get copyWith => __$WeatherModelCopyWithImpl<_WeatherModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WeatherModelToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'WeatherModel'))
    ..add(DiagnosticsProperty('id', id))..add(DiagnosticsProperty('main', main))..add(DiagnosticsProperty('description', description))..add(DiagnosticsProperty('icon', icon));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WeatherModel&&(identical(other.id, id) || other.id == id)&&(identical(other.main, main) || other.main == main)&&(identical(other.description, description) || other.description == description)&&(identical(other.icon, icon) || other.icon == icon));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,main,description,icon);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'WeatherModel(id: $id, main: $main, description: $description, icon: $icon)';
}


}

/// @nodoc
abstract mixin class _$WeatherModelCopyWith<$Res> implements $WeatherModelCopyWith<$Res> {
  factory _$WeatherModelCopyWith(_WeatherModel value, $Res Function(_WeatherModel) _then) = __$WeatherModelCopyWithImpl;
@override @useResult
$Res call({
 int id, String main, String description, String icon
});




}
/// @nodoc
class __$WeatherModelCopyWithImpl<$Res>
    implements _$WeatherModelCopyWith<$Res> {
  __$WeatherModelCopyWithImpl(this._self, this._then);

  final _WeatherModel _self;
  final $Res Function(_WeatherModel) _then;

/// Create a copy of WeatherModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? main = null,Object? description = null,Object? icon = null,}) {
  return _then(_WeatherModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,main: null == main ? _self.main : main // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$WindModel implements DiagnosticableTreeMixin {

 double get speed; int get deg; double? get gust;
/// Create a copy of WindModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WindModelCopyWith<WindModel> get copyWith => _$WindModelCopyWithImpl<WindModel>(this as WindModel, _$identity);

  /// Serializes this WindModel to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'WindModel'))
    ..add(DiagnosticsProperty('speed', speed))..add(DiagnosticsProperty('deg', deg))..add(DiagnosticsProperty('gust', gust));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WindModel&&(identical(other.speed, speed) || other.speed == speed)&&(identical(other.deg, deg) || other.deg == deg)&&(identical(other.gust, gust) || other.gust == gust));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,speed,deg,gust);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'WindModel(speed: $speed, deg: $deg, gust: $gust)';
}


}

/// @nodoc
abstract mixin class $WindModelCopyWith<$Res>  {
  factory $WindModelCopyWith(WindModel value, $Res Function(WindModel) _then) = _$WindModelCopyWithImpl;
@useResult
$Res call({
 double speed, int deg, double? gust
});




}
/// @nodoc
class _$WindModelCopyWithImpl<$Res>
    implements $WindModelCopyWith<$Res> {
  _$WindModelCopyWithImpl(this._self, this._then);

  final WindModel _self;
  final $Res Function(WindModel) _then;

/// Create a copy of WindModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? speed = null,Object? deg = null,Object? gust = freezed,}) {
  return _then(_self.copyWith(
speed: null == speed ? _self.speed : speed // ignore: cast_nullable_to_non_nullable
as double,deg: null == deg ? _self.deg : deg // ignore: cast_nullable_to_non_nullable
as int,gust: freezed == gust ? _self.gust : gust // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}


/// Adds pattern-matching-related methods to [WindModel].
extension WindModelPatterns on WindModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WindModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WindModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WindModel value)  $default,){
final _that = this;
switch (_that) {
case _WindModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WindModel value)?  $default,){
final _that = this;
switch (_that) {
case _WindModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double speed,  int deg,  double? gust)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WindModel() when $default != null:
return $default(_that.speed,_that.deg,_that.gust);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double speed,  int deg,  double? gust)  $default,) {final _that = this;
switch (_that) {
case _WindModel():
return $default(_that.speed,_that.deg,_that.gust);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double speed,  int deg,  double? gust)?  $default,) {final _that = this;
switch (_that) {
case _WindModel() when $default != null:
return $default(_that.speed,_that.deg,_that.gust);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WindModel extends WindModel with DiagnosticableTreeMixin {
  const _WindModel({required this.speed, required this.deg, this.gust}): super._();
  factory _WindModel.fromJson(Map<String, dynamic> json) => _$WindModelFromJson(json);

@override final  double speed;
@override final  int deg;
@override final  double? gust;

/// Create a copy of WindModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WindModelCopyWith<_WindModel> get copyWith => __$WindModelCopyWithImpl<_WindModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WindModelToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'WindModel'))
    ..add(DiagnosticsProperty('speed', speed))..add(DiagnosticsProperty('deg', deg))..add(DiagnosticsProperty('gust', gust));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WindModel&&(identical(other.speed, speed) || other.speed == speed)&&(identical(other.deg, deg) || other.deg == deg)&&(identical(other.gust, gust) || other.gust == gust));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,speed,deg,gust);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'WindModel(speed: $speed, deg: $deg, gust: $gust)';
}


}

/// @nodoc
abstract mixin class _$WindModelCopyWith<$Res> implements $WindModelCopyWith<$Res> {
  factory _$WindModelCopyWith(_WindModel value, $Res Function(_WindModel) _then) = __$WindModelCopyWithImpl;
@override @useResult
$Res call({
 double speed, int deg, double? gust
});




}
/// @nodoc
class __$WindModelCopyWithImpl<$Res>
    implements _$WindModelCopyWith<$Res> {
  __$WindModelCopyWithImpl(this._self, this._then);

  final _WindModel _self;
  final $Res Function(_WindModel) _then;

/// Create a copy of WindModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? speed = null,Object? deg = null,Object? gust = freezed,}) {
  return _then(_WindModel(
speed: null == speed ? _self.speed : speed // ignore: cast_nullable_to_non_nullable
as double,deg: null == deg ? _self.deg : deg // ignore: cast_nullable_to_non_nullable
as int,gust: freezed == gust ? _self.gust : gust // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}

// dart format on
