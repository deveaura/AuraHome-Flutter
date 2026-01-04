// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'device_limit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DeviceLimit {

 bool get canAddDevice; int get remainingSlots;
/// Create a copy of DeviceLimit
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeviceLimitCopyWith<DeviceLimit> get copyWith => _$DeviceLimitCopyWithImpl<DeviceLimit>(this as DeviceLimit, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeviceLimit&&(identical(other.canAddDevice, canAddDevice) || other.canAddDevice == canAddDevice)&&(identical(other.remainingSlots, remainingSlots) || other.remainingSlots == remainingSlots));
}


@override
int get hashCode => Object.hash(runtimeType,canAddDevice,remainingSlots);

@override
String toString() {
  return 'DeviceLimit(canAddDevice: $canAddDevice, remainingSlots: $remainingSlots)';
}


}

/// @nodoc
abstract mixin class $DeviceLimitCopyWith<$Res>  {
  factory $DeviceLimitCopyWith(DeviceLimit value, $Res Function(DeviceLimit) _then) = _$DeviceLimitCopyWithImpl;
@useResult
$Res call({
 bool canAddDevice, int remainingSlots
});




}
/// @nodoc
class _$DeviceLimitCopyWithImpl<$Res>
    implements $DeviceLimitCopyWith<$Res> {
  _$DeviceLimitCopyWithImpl(this._self, this._then);

  final DeviceLimit _self;
  final $Res Function(DeviceLimit) _then;

/// Create a copy of DeviceLimit
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? canAddDevice = null,Object? remainingSlots = null,}) {
  return _then(_self.copyWith(
canAddDevice: null == canAddDevice ? _self.canAddDevice : canAddDevice // ignore: cast_nullable_to_non_nullable
as bool,remainingSlots: null == remainingSlots ? _self.remainingSlots : remainingSlots // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [DeviceLimit].
extension DeviceLimitPatterns on DeviceLimit {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DeviceLimit value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DeviceLimit() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DeviceLimit value)  $default,){
final _that = this;
switch (_that) {
case _DeviceLimit():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DeviceLimit value)?  $default,){
final _that = this;
switch (_that) {
case _DeviceLimit() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool canAddDevice,  int remainingSlots)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DeviceLimit() when $default != null:
return $default(_that.canAddDevice,_that.remainingSlots);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool canAddDevice,  int remainingSlots)  $default,) {final _that = this;
switch (_that) {
case _DeviceLimit():
return $default(_that.canAddDevice,_that.remainingSlots);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool canAddDevice,  int remainingSlots)?  $default,) {final _that = this;
switch (_that) {
case _DeviceLimit() when $default != null:
return $default(_that.canAddDevice,_that.remainingSlots);case _:
  return null;

}
}

}

/// @nodoc


class _DeviceLimit implements DeviceLimit {
  const _DeviceLimit({required this.canAddDevice, required this.remainingSlots});
  

@override final  bool canAddDevice;
@override final  int remainingSlots;

/// Create a copy of DeviceLimit
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeviceLimitCopyWith<_DeviceLimit> get copyWith => __$DeviceLimitCopyWithImpl<_DeviceLimit>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeviceLimit&&(identical(other.canAddDevice, canAddDevice) || other.canAddDevice == canAddDevice)&&(identical(other.remainingSlots, remainingSlots) || other.remainingSlots == remainingSlots));
}


@override
int get hashCode => Object.hash(runtimeType,canAddDevice,remainingSlots);

@override
String toString() {
  return 'DeviceLimit(canAddDevice: $canAddDevice, remainingSlots: $remainingSlots)';
}


}

/// @nodoc
abstract mixin class _$DeviceLimitCopyWith<$Res> implements $DeviceLimitCopyWith<$Res> {
  factory _$DeviceLimitCopyWith(_DeviceLimit value, $Res Function(_DeviceLimit) _then) = __$DeviceLimitCopyWithImpl;
@override @useResult
$Res call({
 bool canAddDevice, int remainingSlots
});




}
/// @nodoc
class __$DeviceLimitCopyWithImpl<$Res>
    implements _$DeviceLimitCopyWith<$Res> {
  __$DeviceLimitCopyWithImpl(this._self, this._then);

  final _DeviceLimit _self;
  final $Res Function(_DeviceLimit) _then;

/// Create a copy of DeviceLimit
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? canAddDevice = null,Object? remainingSlots = null,}) {
  return _then(_DeviceLimit(
canAddDevice: null == canAddDevice ? _self.canAddDevice : canAddDevice // ignore: cast_nullable_to_non_nullable
as bool,remainingSlots: null == remainingSlots ? _self.remainingSlots : remainingSlots // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
