// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'device_sensor_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DeviceSensorModel implements DiagnosticableTreeMixin {

 int get id; String get sensorId; String get type; String get unit; String get mqttTopic; DateTime get createdAt; DateTime get updatedAt;
/// Create a copy of DeviceSensorModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeviceSensorModelCopyWith<DeviceSensorModel> get copyWith => _$DeviceSensorModelCopyWithImpl<DeviceSensorModel>(this as DeviceSensorModel, _$identity);

  /// Serializes this DeviceSensorModel to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'DeviceSensorModel'))
    ..add(DiagnosticsProperty('id', id))..add(DiagnosticsProperty('sensorId', sensorId))..add(DiagnosticsProperty('type', type))..add(DiagnosticsProperty('unit', unit))..add(DiagnosticsProperty('mqttTopic', mqttTopic))..add(DiagnosticsProperty('createdAt', createdAt))..add(DiagnosticsProperty('updatedAt', updatedAt));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeviceSensorModel&&(identical(other.id, id) || other.id == id)&&(identical(other.sensorId, sensorId) || other.sensorId == sensorId)&&(identical(other.type, type) || other.type == type)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.mqttTopic, mqttTopic) || other.mqttTopic == mqttTopic)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,sensorId,type,unit,mqttTopic,createdAt,updatedAt);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'DeviceSensorModel(id: $id, sensorId: $sensorId, type: $type, unit: $unit, mqttTopic: $mqttTopic, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class $DeviceSensorModelCopyWith<$Res>  {
  factory $DeviceSensorModelCopyWith(DeviceSensorModel value, $Res Function(DeviceSensorModel) _then) = _$DeviceSensorModelCopyWithImpl;
@useResult
$Res call({
 int id, String sensorId, String type, String unit, String mqttTopic, DateTime createdAt, DateTime updatedAt
});




}
/// @nodoc
class _$DeviceSensorModelCopyWithImpl<$Res>
    implements $DeviceSensorModelCopyWith<$Res> {
  _$DeviceSensorModelCopyWithImpl(this._self, this._then);

  final DeviceSensorModel _self;
  final $Res Function(DeviceSensorModel) _then;

/// Create a copy of DeviceSensorModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? sensorId = null,Object? type = null,Object? unit = null,Object? mqttTopic = null,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,sensorId: null == sensorId ? _self.sensorId : sensorId // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String,mqttTopic: null == mqttTopic ? _self.mqttTopic : mqttTopic // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [DeviceSensorModel].
extension DeviceSensorModelPatterns on DeviceSensorModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DeviceSensorModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DeviceSensorModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DeviceSensorModel value)  $default,){
final _that = this;
switch (_that) {
case _DeviceSensorModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DeviceSensorModel value)?  $default,){
final _that = this;
switch (_that) {
case _DeviceSensorModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String sensorId,  String type,  String unit,  String mqttTopic,  DateTime createdAt,  DateTime updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DeviceSensorModel() when $default != null:
return $default(_that.id,_that.sensorId,_that.type,_that.unit,_that.mqttTopic,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String sensorId,  String type,  String unit,  String mqttTopic,  DateTime createdAt,  DateTime updatedAt)  $default,) {final _that = this;
switch (_that) {
case _DeviceSensorModel():
return $default(_that.id,_that.sensorId,_that.type,_that.unit,_that.mqttTopic,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String sensorId,  String type,  String unit,  String mqttTopic,  DateTime createdAt,  DateTime updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _DeviceSensorModel() when $default != null:
return $default(_that.id,_that.sensorId,_that.type,_that.unit,_that.mqttTopic,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DeviceSensorModel extends DeviceSensorModel with DiagnosticableTreeMixin {
  const _DeviceSensorModel({required this.id, required this.sensorId, required this.type, required this.unit, required this.mqttTopic, required this.createdAt, required this.updatedAt}): super._();
  factory _DeviceSensorModel.fromJson(Map<String, dynamic> json) => _$DeviceSensorModelFromJson(json);

@override final  int id;
@override final  String sensorId;
@override final  String type;
@override final  String unit;
@override final  String mqttTopic;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;

/// Create a copy of DeviceSensorModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeviceSensorModelCopyWith<_DeviceSensorModel> get copyWith => __$DeviceSensorModelCopyWithImpl<_DeviceSensorModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DeviceSensorModelToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'DeviceSensorModel'))
    ..add(DiagnosticsProperty('id', id))..add(DiagnosticsProperty('sensorId', sensorId))..add(DiagnosticsProperty('type', type))..add(DiagnosticsProperty('unit', unit))..add(DiagnosticsProperty('mqttTopic', mqttTopic))..add(DiagnosticsProperty('createdAt', createdAt))..add(DiagnosticsProperty('updatedAt', updatedAt));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeviceSensorModel&&(identical(other.id, id) || other.id == id)&&(identical(other.sensorId, sensorId) || other.sensorId == sensorId)&&(identical(other.type, type) || other.type == type)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.mqttTopic, mqttTopic) || other.mqttTopic == mqttTopic)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,sensorId,type,unit,mqttTopic,createdAt,updatedAt);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'DeviceSensorModel(id: $id, sensorId: $sensorId, type: $type, unit: $unit, mqttTopic: $mqttTopic, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$DeviceSensorModelCopyWith<$Res> implements $DeviceSensorModelCopyWith<$Res> {
  factory _$DeviceSensorModelCopyWith(_DeviceSensorModel value, $Res Function(_DeviceSensorModel) _then) = __$DeviceSensorModelCopyWithImpl;
@override @useResult
$Res call({
 int id, String sensorId, String type, String unit, String mqttTopic, DateTime createdAt, DateTime updatedAt
});




}
/// @nodoc
class __$DeviceSensorModelCopyWithImpl<$Res>
    implements _$DeviceSensorModelCopyWith<$Res> {
  __$DeviceSensorModelCopyWithImpl(this._self, this._then);

  final _DeviceSensorModel _self;
  final $Res Function(_DeviceSensorModel) _then;

/// Create a copy of DeviceSensorModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? sensorId = null,Object? type = null,Object? unit = null,Object? mqttTopic = null,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(_DeviceSensorModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,sensorId: null == sensorId ? _self.sensorId : sensorId // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String,mqttTopic: null == mqttTopic ? _self.mqttTopic : mqttTopic // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
