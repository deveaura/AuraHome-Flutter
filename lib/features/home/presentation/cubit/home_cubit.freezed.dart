// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'home_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$HomeState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'HomeState()';
}


}

/// @nodoc
class $HomeStateCopyWith<$Res>  {
$HomeStateCopyWith(HomeState _, $Res Function(HomeState) __);
}


/// Adds pattern-matching-related methods to [HomeState].
extension HomeStatePatterns on HomeState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Initial value)?  initial,TResult Function( _FetchingGeolocation value)?  fetchingGeolocation,TResult Function( _FetchedIpGeolocation value)?  fetchedGeolocation,TResult Function( _GeolocationError value)?  geolocationError,TResult Function( _FetchingWeather value)?  fetchingWeather,TResult Function( _FetchedWeather value)?  fetchedWeather,TResult Function( _WeatherError value)?  weatherError,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _FetchingGeolocation() when fetchingGeolocation != null:
return fetchingGeolocation(_that);case _FetchedIpGeolocation() when fetchedGeolocation != null:
return fetchedGeolocation(_that);case _GeolocationError() when geolocationError != null:
return geolocationError(_that);case _FetchingWeather() when fetchingWeather != null:
return fetchingWeather(_that);case _FetchedWeather() when fetchedWeather != null:
return fetchedWeather(_that);case _WeatherError() when weatherError != null:
return weatherError(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Initial value)  initial,required TResult Function( _FetchingGeolocation value)  fetchingGeolocation,required TResult Function( _FetchedIpGeolocation value)  fetchedGeolocation,required TResult Function( _GeolocationError value)  geolocationError,required TResult Function( _FetchingWeather value)  fetchingWeather,required TResult Function( _FetchedWeather value)  fetchedWeather,required TResult Function( _WeatherError value)  weatherError,}){
final _that = this;
switch (_that) {
case _Initial():
return initial(_that);case _FetchingGeolocation():
return fetchingGeolocation(_that);case _FetchedIpGeolocation():
return fetchedGeolocation(_that);case _GeolocationError():
return geolocationError(_that);case _FetchingWeather():
return fetchingWeather(_that);case _FetchedWeather():
return fetchedWeather(_that);case _WeatherError():
return weatherError(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Initial value)?  initial,TResult? Function( _FetchingGeolocation value)?  fetchingGeolocation,TResult? Function( _FetchedIpGeolocation value)?  fetchedGeolocation,TResult? Function( _GeolocationError value)?  geolocationError,TResult? Function( _FetchingWeather value)?  fetchingWeather,TResult? Function( _FetchedWeather value)?  fetchedWeather,TResult? Function( _WeatherError value)?  weatherError,}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _FetchingGeolocation() when fetchingGeolocation != null:
return fetchingGeolocation(_that);case _FetchedIpGeolocation() when fetchedGeolocation != null:
return fetchedGeolocation(_that);case _GeolocationError() when geolocationError != null:
return geolocationError(_that);case _FetchingWeather() when fetchingWeather != null:
return fetchingWeather(_that);case _FetchedWeather() when fetchedWeather != null:
return fetchedWeather(_that);case _WeatherError() when weatherError != null:
return weatherError(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  fetchingGeolocation,TResult Function( Position position)?  fetchedGeolocation,TResult Function( String message)?  geolocationError,TResult Function()?  fetchingWeather,TResult Function( GeolocationWeather weather)?  fetchedWeather,TResult Function( String message)?  weatherError,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _FetchingGeolocation() when fetchingGeolocation != null:
return fetchingGeolocation();case _FetchedIpGeolocation() when fetchedGeolocation != null:
return fetchedGeolocation(_that.position);case _GeolocationError() when geolocationError != null:
return geolocationError(_that.message);case _FetchingWeather() when fetchingWeather != null:
return fetchingWeather();case _FetchedWeather() when fetchedWeather != null:
return fetchedWeather(_that.weather);case _WeatherError() when weatherError != null:
return weatherError(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  fetchingGeolocation,required TResult Function( Position position)  fetchedGeolocation,required TResult Function( String message)  geolocationError,required TResult Function()  fetchingWeather,required TResult Function( GeolocationWeather weather)  fetchedWeather,required TResult Function( String message)  weatherError,}) {final _that = this;
switch (_that) {
case _Initial():
return initial();case _FetchingGeolocation():
return fetchingGeolocation();case _FetchedIpGeolocation():
return fetchedGeolocation(_that.position);case _GeolocationError():
return geolocationError(_that.message);case _FetchingWeather():
return fetchingWeather();case _FetchedWeather():
return fetchedWeather(_that.weather);case _WeatherError():
return weatherError(_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  fetchingGeolocation,TResult? Function( Position position)?  fetchedGeolocation,TResult? Function( String message)?  geolocationError,TResult? Function()?  fetchingWeather,TResult? Function( GeolocationWeather weather)?  fetchedWeather,TResult? Function( String message)?  weatherError,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _FetchingGeolocation() when fetchingGeolocation != null:
return fetchingGeolocation();case _FetchedIpGeolocation() when fetchedGeolocation != null:
return fetchedGeolocation(_that.position);case _GeolocationError() when geolocationError != null:
return geolocationError(_that.message);case _FetchingWeather() when fetchingWeather != null:
return fetchingWeather();case _FetchedWeather() when fetchedWeather != null:
return fetchedWeather(_that.weather);case _WeatherError() when weatherError != null:
return weatherError(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements HomeState {
  const _Initial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'HomeState.initial()';
}


}




/// @nodoc


class _FetchingGeolocation implements HomeState {
  const _FetchingGeolocation();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FetchingGeolocation);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'HomeState.fetchingGeolocation()';
}


}




/// @nodoc


class _FetchedIpGeolocation implements HomeState {
  const _FetchedIpGeolocation({required this.position});
  

 final  Position position;

/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FetchedIpGeolocationCopyWith<_FetchedIpGeolocation> get copyWith => __$FetchedIpGeolocationCopyWithImpl<_FetchedIpGeolocation>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FetchedIpGeolocation&&(identical(other.position, position) || other.position == position));
}


@override
int get hashCode => Object.hash(runtimeType,position);

@override
String toString() {
  return 'HomeState.fetchedGeolocation(position: $position)';
}


}

/// @nodoc
abstract mixin class _$FetchedIpGeolocationCopyWith<$Res> implements $HomeStateCopyWith<$Res> {
  factory _$FetchedIpGeolocationCopyWith(_FetchedIpGeolocation value, $Res Function(_FetchedIpGeolocation) _then) = __$FetchedIpGeolocationCopyWithImpl;
@useResult
$Res call({
 Position position
});




}
/// @nodoc
class __$FetchedIpGeolocationCopyWithImpl<$Res>
    implements _$FetchedIpGeolocationCopyWith<$Res> {
  __$FetchedIpGeolocationCopyWithImpl(this._self, this._then);

  final _FetchedIpGeolocation _self;
  final $Res Function(_FetchedIpGeolocation) _then;

/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? position = null,}) {
  return _then(_FetchedIpGeolocation(
position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as Position,
  ));
}


}

/// @nodoc


class _GeolocationError implements HomeState {
  const _GeolocationError(this.message);
  

 final  String message;

/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GeolocationErrorCopyWith<_GeolocationError> get copyWith => __$GeolocationErrorCopyWithImpl<_GeolocationError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GeolocationError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'HomeState.geolocationError(message: $message)';
}


}

/// @nodoc
abstract mixin class _$GeolocationErrorCopyWith<$Res> implements $HomeStateCopyWith<$Res> {
  factory _$GeolocationErrorCopyWith(_GeolocationError value, $Res Function(_GeolocationError) _then) = __$GeolocationErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$GeolocationErrorCopyWithImpl<$Res>
    implements _$GeolocationErrorCopyWith<$Res> {
  __$GeolocationErrorCopyWithImpl(this._self, this._then);

  final _GeolocationError _self;
  final $Res Function(_GeolocationError) _then;

/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_GeolocationError(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _FetchingWeather implements HomeState {
  const _FetchingWeather();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FetchingWeather);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'HomeState.fetchingWeather()';
}


}




/// @nodoc


class _FetchedWeather implements HomeState {
  const _FetchedWeather({required this.weather});
  

 final  GeolocationWeather weather;

/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FetchedWeatherCopyWith<_FetchedWeather> get copyWith => __$FetchedWeatherCopyWithImpl<_FetchedWeather>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FetchedWeather&&(identical(other.weather, weather) || other.weather == weather));
}


@override
int get hashCode => Object.hash(runtimeType,weather);

@override
String toString() {
  return 'HomeState.fetchedWeather(weather: $weather)';
}


}

/// @nodoc
abstract mixin class _$FetchedWeatherCopyWith<$Res> implements $HomeStateCopyWith<$Res> {
  factory _$FetchedWeatherCopyWith(_FetchedWeather value, $Res Function(_FetchedWeather) _then) = __$FetchedWeatherCopyWithImpl;
@useResult
$Res call({
 GeolocationWeather weather
});




}
/// @nodoc
class __$FetchedWeatherCopyWithImpl<$Res>
    implements _$FetchedWeatherCopyWith<$Res> {
  __$FetchedWeatherCopyWithImpl(this._self, this._then);

  final _FetchedWeather _self;
  final $Res Function(_FetchedWeather) _then;

/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? weather = null,}) {
  return _then(_FetchedWeather(
weather: null == weather ? _self.weather : weather // ignore: cast_nullable_to_non_nullable
as GeolocationWeather,
  ));
}


}

/// @nodoc


class _WeatherError implements HomeState {
  const _WeatherError(this.message);
  

 final  String message;

/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WeatherErrorCopyWith<_WeatherError> get copyWith => __$WeatherErrorCopyWithImpl<_WeatherError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WeatherError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'HomeState.weatherError(message: $message)';
}


}

/// @nodoc
abstract mixin class _$WeatherErrorCopyWith<$Res> implements $HomeStateCopyWith<$Res> {
  factory _$WeatherErrorCopyWith(_WeatherError value, $Res Function(_WeatherError) _then) = __$WeatherErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$WeatherErrorCopyWithImpl<$Res>
    implements _$WeatherErrorCopyWith<$Res> {
  __$WeatherErrorCopyWithImpl(this._self, this._then);

  final _WeatherError _self;
  final $Res Function(_WeatherError) _then;

/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_WeatherError(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
