// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'device_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DeviceState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeviceState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DeviceState()';
}


}

/// @nodoc
class $DeviceStateCopyWith<$Res>  {
$DeviceStateCopyWith(DeviceState _, $Res Function(DeviceState) __);
}


/// Adds pattern-matching-related methods to [DeviceState].
extension DeviceStatePatterns on DeviceState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Initial value)?  initial,TResult Function( _UpdatingLocation value)?  updatingLocation,TResult Function( _UpdatedLocation value)?  updatedLocation,TResult Function( _ErrorUpdatingLocation value)?  errorUpdatingLocation,TResult Function( _MqttConnecting value)?  mqttConnecting,TResult Function( _MqttConnected value)?  mqttConnected,TResult Function( _MqttDisconnected value)?  mqttDisconnected,TResult Function( _MqttError value)?  mqttError,TResult Function( _SensorReadingReceived value)?  sensorReadingReceived,TResult Function( _ControlCommandSent value)?  controlCommandSent,TResult Function( _ControlCommandError value)?  controlCommandError,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _UpdatingLocation() when updatingLocation != null:
return updatingLocation(_that);case _UpdatedLocation() when updatedLocation != null:
return updatedLocation(_that);case _ErrorUpdatingLocation() when errorUpdatingLocation != null:
return errorUpdatingLocation(_that);case _MqttConnecting() when mqttConnecting != null:
return mqttConnecting(_that);case _MqttConnected() when mqttConnected != null:
return mqttConnected(_that);case _MqttDisconnected() when mqttDisconnected != null:
return mqttDisconnected(_that);case _MqttError() when mqttError != null:
return mqttError(_that);case _SensorReadingReceived() when sensorReadingReceived != null:
return sensorReadingReceived(_that);case _ControlCommandSent() when controlCommandSent != null:
return controlCommandSent(_that);case _ControlCommandError() when controlCommandError != null:
return controlCommandError(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Initial value)  initial,required TResult Function( _UpdatingLocation value)  updatingLocation,required TResult Function( _UpdatedLocation value)  updatedLocation,required TResult Function( _ErrorUpdatingLocation value)  errorUpdatingLocation,required TResult Function( _MqttConnecting value)  mqttConnecting,required TResult Function( _MqttConnected value)  mqttConnected,required TResult Function( _MqttDisconnected value)  mqttDisconnected,required TResult Function( _MqttError value)  mqttError,required TResult Function( _SensorReadingReceived value)  sensorReadingReceived,required TResult Function( _ControlCommandSent value)  controlCommandSent,required TResult Function( _ControlCommandError value)  controlCommandError,}){
final _that = this;
switch (_that) {
case _Initial():
return initial(_that);case _UpdatingLocation():
return updatingLocation(_that);case _UpdatedLocation():
return updatedLocation(_that);case _ErrorUpdatingLocation():
return errorUpdatingLocation(_that);case _MqttConnecting():
return mqttConnecting(_that);case _MqttConnected():
return mqttConnected(_that);case _MqttDisconnected():
return mqttDisconnected(_that);case _MqttError():
return mqttError(_that);case _SensorReadingReceived():
return sensorReadingReceived(_that);case _ControlCommandSent():
return controlCommandSent(_that);case _ControlCommandError():
return controlCommandError(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Initial value)?  initial,TResult? Function( _UpdatingLocation value)?  updatingLocation,TResult? Function( _UpdatedLocation value)?  updatedLocation,TResult? Function( _ErrorUpdatingLocation value)?  errorUpdatingLocation,TResult? Function( _MqttConnecting value)?  mqttConnecting,TResult? Function( _MqttConnected value)?  mqttConnected,TResult? Function( _MqttDisconnected value)?  mqttDisconnected,TResult? Function( _MqttError value)?  mqttError,TResult? Function( _SensorReadingReceived value)?  sensorReadingReceived,TResult? Function( _ControlCommandSent value)?  controlCommandSent,TResult? Function( _ControlCommandError value)?  controlCommandError,}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _UpdatingLocation() when updatingLocation != null:
return updatingLocation(_that);case _UpdatedLocation() when updatedLocation != null:
return updatedLocation(_that);case _ErrorUpdatingLocation() when errorUpdatingLocation != null:
return errorUpdatingLocation(_that);case _MqttConnecting() when mqttConnecting != null:
return mqttConnecting(_that);case _MqttConnected() when mqttConnected != null:
return mqttConnected(_that);case _MqttDisconnected() when mqttDisconnected != null:
return mqttDisconnected(_that);case _MqttError() when mqttError != null:
return mqttError(_that);case _SensorReadingReceived() when sensorReadingReceived != null:
return sensorReadingReceived(_that);case _ControlCommandSent() when controlCommandSent != null:
return controlCommandSent(_that);case _ControlCommandError() when controlCommandError != null:
return controlCommandError(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  updatingLocation,TResult Function()?  updatedLocation,TResult Function( String message)?  errorUpdatingLocation,TResult Function()?  mqttConnecting,TResult Function()?  mqttConnected,TResult Function()?  mqttDisconnected,TResult Function( String message)?  mqttError,TResult Function( String sensorId,  SensorReading reading)?  sensorReadingReceived,TResult Function()?  controlCommandSent,TResult Function( String message)?  controlCommandError,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _UpdatingLocation() when updatingLocation != null:
return updatingLocation();case _UpdatedLocation() when updatedLocation != null:
return updatedLocation();case _ErrorUpdatingLocation() when errorUpdatingLocation != null:
return errorUpdatingLocation(_that.message);case _MqttConnecting() when mqttConnecting != null:
return mqttConnecting();case _MqttConnected() when mqttConnected != null:
return mqttConnected();case _MqttDisconnected() when mqttDisconnected != null:
return mqttDisconnected();case _MqttError() when mqttError != null:
return mqttError(_that.message);case _SensorReadingReceived() when sensorReadingReceived != null:
return sensorReadingReceived(_that.sensorId,_that.reading);case _ControlCommandSent() when controlCommandSent != null:
return controlCommandSent();case _ControlCommandError() when controlCommandError != null:
return controlCommandError(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  updatingLocation,required TResult Function()  updatedLocation,required TResult Function( String message)  errorUpdatingLocation,required TResult Function()  mqttConnecting,required TResult Function()  mqttConnected,required TResult Function()  mqttDisconnected,required TResult Function( String message)  mqttError,required TResult Function( String sensorId,  SensorReading reading)  sensorReadingReceived,required TResult Function()  controlCommandSent,required TResult Function( String message)  controlCommandError,}) {final _that = this;
switch (_that) {
case _Initial():
return initial();case _UpdatingLocation():
return updatingLocation();case _UpdatedLocation():
return updatedLocation();case _ErrorUpdatingLocation():
return errorUpdatingLocation(_that.message);case _MqttConnecting():
return mqttConnecting();case _MqttConnected():
return mqttConnected();case _MqttDisconnected():
return mqttDisconnected();case _MqttError():
return mqttError(_that.message);case _SensorReadingReceived():
return sensorReadingReceived(_that.sensorId,_that.reading);case _ControlCommandSent():
return controlCommandSent();case _ControlCommandError():
return controlCommandError(_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  updatingLocation,TResult? Function()?  updatedLocation,TResult? Function( String message)?  errorUpdatingLocation,TResult? Function()?  mqttConnecting,TResult? Function()?  mqttConnected,TResult? Function()?  mqttDisconnected,TResult? Function( String message)?  mqttError,TResult? Function( String sensorId,  SensorReading reading)?  sensorReadingReceived,TResult? Function()?  controlCommandSent,TResult? Function( String message)?  controlCommandError,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _UpdatingLocation() when updatingLocation != null:
return updatingLocation();case _UpdatedLocation() when updatedLocation != null:
return updatedLocation();case _ErrorUpdatingLocation() when errorUpdatingLocation != null:
return errorUpdatingLocation(_that.message);case _MqttConnecting() when mqttConnecting != null:
return mqttConnecting();case _MqttConnected() when mqttConnected != null:
return mqttConnected();case _MqttDisconnected() when mqttDisconnected != null:
return mqttDisconnected();case _MqttError() when mqttError != null:
return mqttError(_that.message);case _SensorReadingReceived() when sensorReadingReceived != null:
return sensorReadingReceived(_that.sensorId,_that.reading);case _ControlCommandSent() when controlCommandSent != null:
return controlCommandSent();case _ControlCommandError() when controlCommandError != null:
return controlCommandError(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements DeviceState {
  const _Initial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DeviceState.initial()';
}


}




/// @nodoc


class _UpdatingLocation implements DeviceState {
  const _UpdatingLocation();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdatingLocation);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DeviceState.updatingLocation()';
}


}




/// @nodoc


class _UpdatedLocation implements DeviceState {
  const _UpdatedLocation();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdatedLocation);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DeviceState.updatedLocation()';
}


}




/// @nodoc


class _ErrorUpdatingLocation implements DeviceState {
  const _ErrorUpdatingLocation(this.message);
  

 final  String message;

/// Create a copy of DeviceState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ErrorUpdatingLocationCopyWith<_ErrorUpdatingLocation> get copyWith => __$ErrorUpdatingLocationCopyWithImpl<_ErrorUpdatingLocation>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ErrorUpdatingLocation&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'DeviceState.errorUpdatingLocation(message: $message)';
}


}

/// @nodoc
abstract mixin class _$ErrorUpdatingLocationCopyWith<$Res> implements $DeviceStateCopyWith<$Res> {
  factory _$ErrorUpdatingLocationCopyWith(_ErrorUpdatingLocation value, $Res Function(_ErrorUpdatingLocation) _then) = __$ErrorUpdatingLocationCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$ErrorUpdatingLocationCopyWithImpl<$Res>
    implements _$ErrorUpdatingLocationCopyWith<$Res> {
  __$ErrorUpdatingLocationCopyWithImpl(this._self, this._then);

  final _ErrorUpdatingLocation _self;
  final $Res Function(_ErrorUpdatingLocation) _then;

/// Create a copy of DeviceState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_ErrorUpdatingLocation(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _MqttConnecting implements DeviceState {
  const _MqttConnecting();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MqttConnecting);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DeviceState.mqttConnecting()';
}


}




/// @nodoc


class _MqttConnected implements DeviceState {
  const _MqttConnected();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MqttConnected);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DeviceState.mqttConnected()';
}


}




/// @nodoc


class _MqttDisconnected implements DeviceState {
  const _MqttDisconnected();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MqttDisconnected);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DeviceState.mqttDisconnected()';
}


}




/// @nodoc


class _MqttError implements DeviceState {
  const _MqttError(this.message);
  

 final  String message;

/// Create a copy of DeviceState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MqttErrorCopyWith<_MqttError> get copyWith => __$MqttErrorCopyWithImpl<_MqttError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MqttError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'DeviceState.mqttError(message: $message)';
}


}

/// @nodoc
abstract mixin class _$MqttErrorCopyWith<$Res> implements $DeviceStateCopyWith<$Res> {
  factory _$MqttErrorCopyWith(_MqttError value, $Res Function(_MqttError) _then) = __$MqttErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$MqttErrorCopyWithImpl<$Res>
    implements _$MqttErrorCopyWith<$Res> {
  __$MqttErrorCopyWithImpl(this._self, this._then);

  final _MqttError _self;
  final $Res Function(_MqttError) _then;

/// Create a copy of DeviceState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_MqttError(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _SensorReadingReceived implements DeviceState {
  const _SensorReadingReceived({required this.sensorId, required this.reading});
  

 final  String sensorId;
 final  SensorReading reading;

/// Create a copy of DeviceState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SensorReadingReceivedCopyWith<_SensorReadingReceived> get copyWith => __$SensorReadingReceivedCopyWithImpl<_SensorReadingReceived>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SensorReadingReceived&&(identical(other.sensorId, sensorId) || other.sensorId == sensorId)&&(identical(other.reading, reading) || other.reading == reading));
}


@override
int get hashCode => Object.hash(runtimeType,sensorId,reading);

@override
String toString() {
  return 'DeviceState.sensorReadingReceived(sensorId: $sensorId, reading: $reading)';
}


}

/// @nodoc
abstract mixin class _$SensorReadingReceivedCopyWith<$Res> implements $DeviceStateCopyWith<$Res> {
  factory _$SensorReadingReceivedCopyWith(_SensorReadingReceived value, $Res Function(_SensorReadingReceived) _then) = __$SensorReadingReceivedCopyWithImpl;
@useResult
$Res call({
 String sensorId, SensorReading reading
});




}
/// @nodoc
class __$SensorReadingReceivedCopyWithImpl<$Res>
    implements _$SensorReadingReceivedCopyWith<$Res> {
  __$SensorReadingReceivedCopyWithImpl(this._self, this._then);

  final _SensorReadingReceived _self;
  final $Res Function(_SensorReadingReceived) _then;

/// Create a copy of DeviceState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? sensorId = null,Object? reading = null,}) {
  return _then(_SensorReadingReceived(
sensorId: null == sensorId ? _self.sensorId : sensorId // ignore: cast_nullable_to_non_nullable
as String,reading: null == reading ? _self.reading : reading // ignore: cast_nullable_to_non_nullable
as SensorReading,
  ));
}


}

/// @nodoc


class _ControlCommandSent implements DeviceState {
  const _ControlCommandSent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ControlCommandSent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DeviceState.controlCommandSent()';
}


}




/// @nodoc


class _ControlCommandError implements DeviceState {
  const _ControlCommandError(this.message);
  

 final  String message;

/// Create a copy of DeviceState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ControlCommandErrorCopyWith<_ControlCommandError> get copyWith => __$ControlCommandErrorCopyWithImpl<_ControlCommandError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ControlCommandError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'DeviceState.controlCommandError(message: $message)';
}


}

/// @nodoc
abstract mixin class _$ControlCommandErrorCopyWith<$Res> implements $DeviceStateCopyWith<$Res> {
  factory _$ControlCommandErrorCopyWith(_ControlCommandError value, $Res Function(_ControlCommandError) _then) = __$ControlCommandErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$ControlCommandErrorCopyWithImpl<$Res>
    implements _$ControlCommandErrorCopyWith<$Res> {
  __$ControlCommandErrorCopyWithImpl(this._self, this._then);

  final _ControlCommandError _self;
  final $Res Function(_ControlCommandError) _then;

/// Create a copy of DeviceState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_ControlCommandError(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
