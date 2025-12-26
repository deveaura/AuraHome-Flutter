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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Initial value)?  initial,TResult Function( _FetchingWeather value)?  fetchingWeather,TResult Function( _FetchedWeather value)?  fetchedWeather,TResult Function( _WeatherError value)?  weatherError,TResult Function( _FetchingDevices value)?  fetchingDevices,TResult Function( _FetchedDevices value)?  fetchedDevices,TResult Function( _DevicesError value)?  devicesError,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _FetchingWeather() when fetchingWeather != null:
return fetchingWeather(_that);case _FetchedWeather() when fetchedWeather != null:
return fetchedWeather(_that);case _WeatherError() when weatherError != null:
return weatherError(_that);case _FetchingDevices() when fetchingDevices != null:
return fetchingDevices(_that);case _FetchedDevices() when fetchedDevices != null:
return fetchedDevices(_that);case _DevicesError() when devicesError != null:
return devicesError(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Initial value)  initial,required TResult Function( _FetchingWeather value)  fetchingWeather,required TResult Function( _FetchedWeather value)  fetchedWeather,required TResult Function( _WeatherError value)  weatherError,required TResult Function( _FetchingDevices value)  fetchingDevices,required TResult Function( _FetchedDevices value)  fetchedDevices,required TResult Function( _DevicesError value)  devicesError,}){
final _that = this;
switch (_that) {
case _Initial():
return initial(_that);case _FetchingWeather():
return fetchingWeather(_that);case _FetchedWeather():
return fetchedWeather(_that);case _WeatherError():
return weatherError(_that);case _FetchingDevices():
return fetchingDevices(_that);case _FetchedDevices():
return fetchedDevices(_that);case _DevicesError():
return devicesError(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Initial value)?  initial,TResult? Function( _FetchingWeather value)?  fetchingWeather,TResult? Function( _FetchedWeather value)?  fetchedWeather,TResult? Function( _WeatherError value)?  weatherError,TResult? Function( _FetchingDevices value)?  fetchingDevices,TResult? Function( _FetchedDevices value)?  fetchedDevices,TResult? Function( _DevicesError value)?  devicesError,}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _FetchingWeather() when fetchingWeather != null:
return fetchingWeather(_that);case _FetchedWeather() when fetchedWeather != null:
return fetchedWeather(_that);case _WeatherError() when weatherError != null:
return weatherError(_that);case _FetchingDevices() when fetchingDevices != null:
return fetchingDevices(_that);case _FetchedDevices() when fetchedDevices != null:
return fetchedDevices(_that);case _DevicesError() when devicesError != null:
return devicesError(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  fetchingWeather,TResult Function( WeatherSummary weather)?  fetchedWeather,TResult Function( Failure failure)?  weatherError,TResult Function()?  fetchingDevices,TResult Function( List<Device> devices)?  fetchedDevices,TResult Function( String message)?  devicesError,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _FetchingWeather() when fetchingWeather != null:
return fetchingWeather();case _FetchedWeather() when fetchedWeather != null:
return fetchedWeather(_that.weather);case _WeatherError() when weatherError != null:
return weatherError(_that.failure);case _FetchingDevices() when fetchingDevices != null:
return fetchingDevices();case _FetchedDevices() when fetchedDevices != null:
return fetchedDevices(_that.devices);case _DevicesError() when devicesError != null:
return devicesError(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  fetchingWeather,required TResult Function( WeatherSummary weather)  fetchedWeather,required TResult Function( Failure failure)  weatherError,required TResult Function()  fetchingDevices,required TResult Function( List<Device> devices)  fetchedDevices,required TResult Function( String message)  devicesError,}) {final _that = this;
switch (_that) {
case _Initial():
return initial();case _FetchingWeather():
return fetchingWeather();case _FetchedWeather():
return fetchedWeather(_that.weather);case _WeatherError():
return weatherError(_that.failure);case _FetchingDevices():
return fetchingDevices();case _FetchedDevices():
return fetchedDevices(_that.devices);case _DevicesError():
return devicesError(_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  fetchingWeather,TResult? Function( WeatherSummary weather)?  fetchedWeather,TResult? Function( Failure failure)?  weatherError,TResult? Function()?  fetchingDevices,TResult? Function( List<Device> devices)?  fetchedDevices,TResult? Function( String message)?  devicesError,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _FetchingWeather() when fetchingWeather != null:
return fetchingWeather();case _FetchedWeather() when fetchedWeather != null:
return fetchedWeather(_that.weather);case _WeatherError() when weatherError != null:
return weatherError(_that.failure);case _FetchingDevices() when fetchingDevices != null:
return fetchingDevices();case _FetchedDevices() when fetchedDevices != null:
return fetchedDevices(_that.devices);case _DevicesError() when devicesError != null:
return devicesError(_that.message);case _:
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
  

 final  WeatherSummary weather;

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
 WeatherSummary weather
});


$WeatherSummaryCopyWith<$Res> get weather;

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
as WeatherSummary,
  ));
}

/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WeatherSummaryCopyWith<$Res> get weather {
  
  return $WeatherSummaryCopyWith<$Res>(_self.weather, (value) {
    return _then(_self.copyWith(weather: value));
  });
}
}

/// @nodoc


class _WeatherError implements HomeState {
  const _WeatherError(this.failure);
  

 final  Failure failure;

/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WeatherErrorCopyWith<_WeatherError> get copyWith => __$WeatherErrorCopyWithImpl<_WeatherError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WeatherError&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode => Object.hash(runtimeType,failure);

@override
String toString() {
  return 'HomeState.weatherError(failure: $failure)';
}


}

/// @nodoc
abstract mixin class _$WeatherErrorCopyWith<$Res> implements $HomeStateCopyWith<$Res> {
  factory _$WeatherErrorCopyWith(_WeatherError value, $Res Function(_WeatherError) _then) = __$WeatherErrorCopyWithImpl;
@useResult
$Res call({
 Failure failure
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
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(_WeatherError(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}


}

/// @nodoc


class _FetchingDevices implements HomeState {
  const _FetchingDevices();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FetchingDevices);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'HomeState.fetchingDevices()';
}


}




/// @nodoc


class _FetchedDevices implements HomeState {
  const _FetchedDevices({required final  List<Device> devices}): _devices = devices;
  

 final  List<Device> _devices;
 List<Device> get devices {
  if (_devices is EqualUnmodifiableListView) return _devices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_devices);
}


/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FetchedDevicesCopyWith<_FetchedDevices> get copyWith => __$FetchedDevicesCopyWithImpl<_FetchedDevices>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FetchedDevices&&const DeepCollectionEquality().equals(other._devices, _devices));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_devices));

@override
String toString() {
  return 'HomeState.fetchedDevices(devices: $devices)';
}


}

/// @nodoc
abstract mixin class _$FetchedDevicesCopyWith<$Res> implements $HomeStateCopyWith<$Res> {
  factory _$FetchedDevicesCopyWith(_FetchedDevices value, $Res Function(_FetchedDevices) _then) = __$FetchedDevicesCopyWithImpl;
@useResult
$Res call({
 List<Device> devices
});




}
/// @nodoc
class __$FetchedDevicesCopyWithImpl<$Res>
    implements _$FetchedDevicesCopyWith<$Res> {
  __$FetchedDevicesCopyWithImpl(this._self, this._then);

  final _FetchedDevices _self;
  final $Res Function(_FetchedDevices) _then;

/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? devices = null,}) {
  return _then(_FetchedDevices(
devices: null == devices ? _self._devices : devices // ignore: cast_nullable_to_non_nullable
as List<Device>,
  ));
}


}

/// @nodoc


class _DevicesError implements HomeState {
  const _DevicesError(this.message);
  

 final  String message;

/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DevicesErrorCopyWith<_DevicesError> get copyWith => __$DevicesErrorCopyWithImpl<_DevicesError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DevicesError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'HomeState.devicesError(message: $message)';
}


}

/// @nodoc
abstract mixin class _$DevicesErrorCopyWith<$Res> implements $HomeStateCopyWith<$Res> {
  factory _$DevicesErrorCopyWith(_DevicesError value, $Res Function(_DevicesError) _then) = __$DevicesErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$DevicesErrorCopyWithImpl<$Res>
    implements _$DevicesErrorCopyWith<$Res> {
  __$DevicesErrorCopyWithImpl(this._self, this._then);

  final _DevicesError _self;
  final $Res Function(_DevicesError) _then;

/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_DevicesError(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
