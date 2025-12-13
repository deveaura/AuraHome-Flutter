// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'device_control_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DeviceControlModel implements DiagnosticableTreeMixin {

 int get id; String get controlId; String get type; String get mqttTopic; DateTime get createdAt; DateTime get updatedAt;
/// Create a copy of DeviceControlModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeviceControlModelCopyWith<DeviceControlModel> get copyWith => _$DeviceControlModelCopyWithImpl<DeviceControlModel>(this as DeviceControlModel, _$identity);

  /// Serializes this DeviceControlModel to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'DeviceControlModel'))
    ..add(DiagnosticsProperty('id', id))..add(DiagnosticsProperty('controlId', controlId))..add(DiagnosticsProperty('type', type))..add(DiagnosticsProperty('mqttTopic', mqttTopic))..add(DiagnosticsProperty('createdAt', createdAt))..add(DiagnosticsProperty('updatedAt', updatedAt));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeviceControlModel&&(identical(other.id, id) || other.id == id)&&(identical(other.controlId, controlId) || other.controlId == controlId)&&(identical(other.type, type) || other.type == type)&&(identical(other.mqttTopic, mqttTopic) || other.mqttTopic == mqttTopic)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,controlId,type,mqttTopic,createdAt,updatedAt);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'DeviceControlModel(id: $id, controlId: $controlId, type: $type, mqttTopic: $mqttTopic, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class $DeviceControlModelCopyWith<$Res>  {
  factory $DeviceControlModelCopyWith(DeviceControlModel value, $Res Function(DeviceControlModel) _then) = _$DeviceControlModelCopyWithImpl;
@useResult
$Res call({
 int id, String controlId, String type, String mqttTopic, DateTime createdAt, DateTime updatedAt
});




}
/// @nodoc
class _$DeviceControlModelCopyWithImpl<$Res>
    implements $DeviceControlModelCopyWith<$Res> {
  _$DeviceControlModelCopyWithImpl(this._self, this._then);

  final DeviceControlModel _self;
  final $Res Function(DeviceControlModel) _then;

/// Create a copy of DeviceControlModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? controlId = null,Object? type = null,Object? mqttTopic = null,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,controlId: null == controlId ? _self.controlId : controlId // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,mqttTopic: null == mqttTopic ? _self.mqttTopic : mqttTopic // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [DeviceControlModel].
extension DeviceControlModelPatterns on DeviceControlModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DeviceControlModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DeviceControlModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DeviceControlModel value)  $default,){
final _that = this;
switch (_that) {
case _DeviceControlModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DeviceControlModel value)?  $default,){
final _that = this;
switch (_that) {
case _DeviceControlModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String controlId,  String type,  String mqttTopic,  DateTime createdAt,  DateTime updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DeviceControlModel() when $default != null:
return $default(_that.id,_that.controlId,_that.type,_that.mqttTopic,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String controlId,  String type,  String mqttTopic,  DateTime createdAt,  DateTime updatedAt)  $default,) {final _that = this;
switch (_that) {
case _DeviceControlModel():
return $default(_that.id,_that.controlId,_that.type,_that.mqttTopic,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String controlId,  String type,  String mqttTopic,  DateTime createdAt,  DateTime updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _DeviceControlModel() when $default != null:
return $default(_that.id,_that.controlId,_that.type,_that.mqttTopic,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DeviceControlModel extends DeviceControlModel with DiagnosticableTreeMixin {
  const _DeviceControlModel({required this.id, required this.controlId, required this.type, required this.mqttTopic, required this.createdAt, required this.updatedAt}): super._();
  factory _DeviceControlModel.fromJson(Map<String, dynamic> json) => _$DeviceControlModelFromJson(json);

@override final  int id;
@override final  String controlId;
@override final  String type;
@override final  String mqttTopic;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;

/// Create a copy of DeviceControlModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeviceControlModelCopyWith<_DeviceControlModel> get copyWith => __$DeviceControlModelCopyWithImpl<_DeviceControlModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DeviceControlModelToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'DeviceControlModel'))
    ..add(DiagnosticsProperty('id', id))..add(DiagnosticsProperty('controlId', controlId))..add(DiagnosticsProperty('type', type))..add(DiagnosticsProperty('mqttTopic', mqttTopic))..add(DiagnosticsProperty('createdAt', createdAt))..add(DiagnosticsProperty('updatedAt', updatedAt));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeviceControlModel&&(identical(other.id, id) || other.id == id)&&(identical(other.controlId, controlId) || other.controlId == controlId)&&(identical(other.type, type) || other.type == type)&&(identical(other.mqttTopic, mqttTopic) || other.mqttTopic == mqttTopic)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,controlId,type,mqttTopic,createdAt,updatedAt);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'DeviceControlModel(id: $id, controlId: $controlId, type: $type, mqttTopic: $mqttTopic, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$DeviceControlModelCopyWith<$Res> implements $DeviceControlModelCopyWith<$Res> {
  factory _$DeviceControlModelCopyWith(_DeviceControlModel value, $Res Function(_DeviceControlModel) _then) = __$DeviceControlModelCopyWithImpl;
@override @useResult
$Res call({
 int id, String controlId, String type, String mqttTopic, DateTime createdAt, DateTime updatedAt
});




}
/// @nodoc
class __$DeviceControlModelCopyWithImpl<$Res>
    implements _$DeviceControlModelCopyWith<$Res> {
  __$DeviceControlModelCopyWithImpl(this._self, this._then);

  final _DeviceControlModel _self;
  final $Res Function(_DeviceControlModel) _then;

/// Create a copy of DeviceControlModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? controlId = null,Object? type = null,Object? mqttTopic = null,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(_DeviceControlModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,controlId: null == controlId ? _self.controlId : controlId // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,mqttTopic: null == mqttTopic ? _self.mqttTopic : mqttTopic // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
