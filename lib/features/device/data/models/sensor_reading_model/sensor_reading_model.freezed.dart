// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sensor_reading_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SensorReadingModel {

 String get sensorId; String get type; double get value; String get unit; DateTime get timestamp;
/// Create a copy of SensorReadingModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SensorReadingModelCopyWith<SensorReadingModel> get copyWith => _$SensorReadingModelCopyWithImpl<SensorReadingModel>(this as SensorReadingModel, _$identity);

  /// Serializes this SensorReadingModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SensorReadingModel&&(identical(other.sensorId, sensorId) || other.sensorId == sensorId)&&(identical(other.type, type) || other.type == type)&&(identical(other.value, value) || other.value == value)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.timestamp, timestamp) || other.timestamp == timestamp));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,sensorId,type,value,unit,timestamp);

@override
String toString() {
  return 'SensorReadingModel(sensorId: $sensorId, type: $type, value: $value, unit: $unit, timestamp: $timestamp)';
}


}

/// @nodoc
abstract mixin class $SensorReadingModelCopyWith<$Res>  {
  factory $SensorReadingModelCopyWith(SensorReadingModel value, $Res Function(SensorReadingModel) _then) = _$SensorReadingModelCopyWithImpl;
@useResult
$Res call({
 String sensorId, String type, double value, String unit, DateTime timestamp
});




}
/// @nodoc
class _$SensorReadingModelCopyWithImpl<$Res>
    implements $SensorReadingModelCopyWith<$Res> {
  _$SensorReadingModelCopyWithImpl(this._self, this._then);

  final SensorReadingModel _self;
  final $Res Function(SensorReadingModel) _then;

/// Create a copy of SensorReadingModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sensorId = null,Object? type = null,Object? value = null,Object? unit = null,Object? timestamp = null,}) {
  return _then(_self.copyWith(
sensorId: null == sensorId ? _self.sensorId : sensorId // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as double,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [SensorReadingModel].
extension SensorReadingModelPatterns on SensorReadingModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SensorReadingModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SensorReadingModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SensorReadingModel value)  $default,){
final _that = this;
switch (_that) {
case _SensorReadingModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SensorReadingModel value)?  $default,){
final _that = this;
switch (_that) {
case _SensorReadingModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String sensorId,  String type,  double value,  String unit,  DateTime timestamp)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SensorReadingModel() when $default != null:
return $default(_that.sensorId,_that.type,_that.value,_that.unit,_that.timestamp);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String sensorId,  String type,  double value,  String unit,  DateTime timestamp)  $default,) {final _that = this;
switch (_that) {
case _SensorReadingModel():
return $default(_that.sensorId,_that.type,_that.value,_that.unit,_that.timestamp);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String sensorId,  String type,  double value,  String unit,  DateTime timestamp)?  $default,) {final _that = this;
switch (_that) {
case _SensorReadingModel() when $default != null:
return $default(_that.sensorId,_that.type,_that.value,_that.unit,_that.timestamp);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SensorReadingModel extends SensorReadingModel {
  const _SensorReadingModel({required this.sensorId, required this.type, required this.value, required this.unit, required this.timestamp}): super._();
  factory _SensorReadingModel.fromJson(Map<String, dynamic> json) => _$SensorReadingModelFromJson(json);

@override final  String sensorId;
@override final  String type;
@override final  double value;
@override final  String unit;
@override final  DateTime timestamp;

/// Create a copy of SensorReadingModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SensorReadingModelCopyWith<_SensorReadingModel> get copyWith => __$SensorReadingModelCopyWithImpl<_SensorReadingModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SensorReadingModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SensorReadingModel&&(identical(other.sensorId, sensorId) || other.sensorId == sensorId)&&(identical(other.type, type) || other.type == type)&&(identical(other.value, value) || other.value == value)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.timestamp, timestamp) || other.timestamp == timestamp));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,sensorId,type,value,unit,timestamp);

@override
String toString() {
  return 'SensorReadingModel(sensorId: $sensorId, type: $type, value: $value, unit: $unit, timestamp: $timestamp)';
}


}

/// @nodoc
abstract mixin class _$SensorReadingModelCopyWith<$Res> implements $SensorReadingModelCopyWith<$Res> {
  factory _$SensorReadingModelCopyWith(_SensorReadingModel value, $Res Function(_SensorReadingModel) _then) = __$SensorReadingModelCopyWithImpl;
@override @useResult
$Res call({
 String sensorId, String type, double value, String unit, DateTime timestamp
});




}
/// @nodoc
class __$SensorReadingModelCopyWithImpl<$Res>
    implements _$SensorReadingModelCopyWith<$Res> {
  __$SensorReadingModelCopyWithImpl(this._self, this._then);

  final _SensorReadingModel _self;
  final $Res Function(_SensorReadingModel) _then;

/// Create a copy of SensorReadingModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sensorId = null,Object? type = null,Object? value = null,Object? unit = null,Object? timestamp = null,}) {
  return _then(_SensorReadingModel(
sensorId: null == sensorId ? _self.sensorId : sensorId // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as double,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
