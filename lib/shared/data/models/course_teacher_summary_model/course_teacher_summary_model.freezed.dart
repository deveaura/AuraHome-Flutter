// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'course_teacher_summary_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CourseTeacherSummaryModel implements DiagnosticableTreeMixin {

 int get id; String get name;
/// Create a copy of CourseTeacherSummaryModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CourseTeacherSummaryModelCopyWith<CourseTeacherSummaryModel> get copyWith => _$CourseTeacherSummaryModelCopyWithImpl<CourseTeacherSummaryModel>(this as CourseTeacherSummaryModel, _$identity);

  /// Serializes this CourseTeacherSummaryModel to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'CourseTeacherSummaryModel'))
    ..add(DiagnosticsProperty('id', id))..add(DiagnosticsProperty('name', name));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CourseTeacherSummaryModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'CourseTeacherSummaryModel(id: $id, name: $name)';
}


}

/// @nodoc
abstract mixin class $CourseTeacherSummaryModelCopyWith<$Res>  {
  factory $CourseTeacherSummaryModelCopyWith(CourseTeacherSummaryModel value, $Res Function(CourseTeacherSummaryModel) _then) = _$CourseTeacherSummaryModelCopyWithImpl;
@useResult
$Res call({
 int id, String name
});




}
/// @nodoc
class _$CourseTeacherSummaryModelCopyWithImpl<$Res>
    implements $CourseTeacherSummaryModelCopyWith<$Res> {
  _$CourseTeacherSummaryModelCopyWithImpl(this._self, this._then);

  final CourseTeacherSummaryModel _self;
  final $Res Function(CourseTeacherSummaryModel) _then;

/// Create a copy of CourseTeacherSummaryModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [CourseTeacherSummaryModel].
extension CourseTeacherSummaryModelPatterns on CourseTeacherSummaryModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CourseTeacherSummaryModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CourseTeacherSummaryModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CourseTeacherSummaryModel value)  $default,){
final _that = this;
switch (_that) {
case _CourseTeacherSummaryModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CourseTeacherSummaryModel value)?  $default,){
final _that = this;
switch (_that) {
case _CourseTeacherSummaryModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CourseTeacherSummaryModel() when $default != null:
return $default(_that.id,_that.name);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name)  $default,) {final _that = this;
switch (_that) {
case _CourseTeacherSummaryModel():
return $default(_that.id,_that.name);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name)?  $default,) {final _that = this;
switch (_that) {
case _CourseTeacherSummaryModel() when $default != null:
return $default(_that.id,_that.name);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CourseTeacherSummaryModel extends CourseTeacherSummaryModel with DiagnosticableTreeMixin {
  const _CourseTeacherSummaryModel({required this.id, required this.name}): super._();
  factory _CourseTeacherSummaryModel.fromJson(Map<String, dynamic> json) => _$CourseTeacherSummaryModelFromJson(json);

@override final  int id;
@override final  String name;

/// Create a copy of CourseTeacherSummaryModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CourseTeacherSummaryModelCopyWith<_CourseTeacherSummaryModel> get copyWith => __$CourseTeacherSummaryModelCopyWithImpl<_CourseTeacherSummaryModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CourseTeacherSummaryModelToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'CourseTeacherSummaryModel'))
    ..add(DiagnosticsProperty('id', id))..add(DiagnosticsProperty('name', name));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CourseTeacherSummaryModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'CourseTeacherSummaryModel(id: $id, name: $name)';
}


}

/// @nodoc
abstract mixin class _$CourseTeacherSummaryModelCopyWith<$Res> implements $CourseTeacherSummaryModelCopyWith<$Res> {
  factory _$CourseTeacherSummaryModelCopyWith(_CourseTeacherSummaryModel value, $Res Function(_CourseTeacherSummaryModel) _then) = __$CourseTeacherSummaryModelCopyWithImpl;
@override @useResult
$Res call({
 int id, String name
});




}
/// @nodoc
class __$CourseTeacherSummaryModelCopyWithImpl<$Res>
    implements _$CourseTeacherSummaryModelCopyWith<$Res> {
  __$CourseTeacherSummaryModelCopyWithImpl(this._self, this._then);

  final _CourseTeacherSummaryModel _self;
  final $Res Function(_CourseTeacherSummaryModel) _then;

/// Create a copy of CourseTeacherSummaryModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,}) {
  return _then(_CourseTeacherSummaryModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
