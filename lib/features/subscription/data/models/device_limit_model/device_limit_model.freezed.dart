// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'device_limit_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DeviceLimitModel {

 bool get canAddDevice; int get remainingSlots;
/// Create a copy of DeviceLimitModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeviceLimitModelCopyWith<DeviceLimitModel> get copyWith => _$DeviceLimitModelCopyWithImpl<DeviceLimitModel>(this as DeviceLimitModel, _$identity);

  /// Serializes this DeviceLimitModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeviceLimitModel&&(identical(other.canAddDevice, canAddDevice) || other.canAddDevice == canAddDevice)&&(identical(other.remainingSlots, remainingSlots) || other.remainingSlots == remainingSlots));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,canAddDevice,remainingSlots);

@override
String toString() {
  return 'DeviceLimitModel(canAddDevice: $canAddDevice, remainingSlots: $remainingSlots)';
}


}

/// @nodoc
abstract mixin class $DeviceLimitModelCopyWith<$Res>  {
  factory $DeviceLimitModelCopyWith(DeviceLimitModel value, $Res Function(DeviceLimitModel) _then) = _$DeviceLimitModelCopyWithImpl;
@useResult
$Res call({
 bool canAddDevice, int remainingSlots
});




}
/// @nodoc
class _$DeviceLimitModelCopyWithImpl<$Res>
    implements $DeviceLimitModelCopyWith<$Res> {
  _$DeviceLimitModelCopyWithImpl(this._self, this._then);

  final DeviceLimitModel _self;
  final $Res Function(DeviceLimitModel) _then;

/// Create a copy of DeviceLimitModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? canAddDevice = null,Object? remainingSlots = null,}) {
  return _then(_self.copyWith(
canAddDevice: null == canAddDevice ? _self.canAddDevice : canAddDevice // ignore: cast_nullable_to_non_nullable
as bool,remainingSlots: null == remainingSlots ? _self.remainingSlots : remainingSlots // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [DeviceLimitModel].
extension DeviceLimitModelPatterns on DeviceLimitModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DeviceLimitModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DeviceLimitModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DeviceLimitModel value)  $default,){
final _that = this;
switch (_that) {
case _DeviceLimitModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DeviceLimitModel value)?  $default,){
final _that = this;
switch (_that) {
case _DeviceLimitModel() when $default != null:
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
case _DeviceLimitModel() when $default != null:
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
case _DeviceLimitModel():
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
case _DeviceLimitModel() when $default != null:
return $default(_that.canAddDevice,_that.remainingSlots);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DeviceLimitModel extends DeviceLimitModel {
  const _DeviceLimitModel({required this.canAddDevice, required this.remainingSlots}): super._();
  factory _DeviceLimitModel.fromJson(Map<String, dynamic> json) => _$DeviceLimitModelFromJson(json);

@override final  bool canAddDevice;
@override final  int remainingSlots;

/// Create a copy of DeviceLimitModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeviceLimitModelCopyWith<_DeviceLimitModel> get copyWith => __$DeviceLimitModelCopyWithImpl<_DeviceLimitModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DeviceLimitModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeviceLimitModel&&(identical(other.canAddDevice, canAddDevice) || other.canAddDevice == canAddDevice)&&(identical(other.remainingSlots, remainingSlots) || other.remainingSlots == remainingSlots));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,canAddDevice,remainingSlots);

@override
String toString() {
  return 'DeviceLimitModel(canAddDevice: $canAddDevice, remainingSlots: $remainingSlots)';
}


}

/// @nodoc
abstract mixin class _$DeviceLimitModelCopyWith<$Res> implements $DeviceLimitModelCopyWith<$Res> {
  factory _$DeviceLimitModelCopyWith(_DeviceLimitModel value, $Res Function(_DeviceLimitModel) _then) = __$DeviceLimitModelCopyWithImpl;
@override @useResult
$Res call({
 bool canAddDevice, int remainingSlots
});




}
/// @nodoc
class __$DeviceLimitModelCopyWithImpl<$Res>
    implements _$DeviceLimitModelCopyWith<$Res> {
  __$DeviceLimitModelCopyWithImpl(this._self, this._then);

  final _DeviceLimitModel _self;
  final $Res Function(_DeviceLimitModel) _then;

/// Create a copy of DeviceLimitModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? canAddDevice = null,Object? remainingSlots = null,}) {
  return _then(_DeviceLimitModel(
canAddDevice: null == canAddDevice ? _self.canAddDevice : canAddDevice // ignore: cast_nullable_to_non_nullable
as bool,remainingSlots: null == remainingSlots ? _self.remainingSlots : remainingSlots // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
