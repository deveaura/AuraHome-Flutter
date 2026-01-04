// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'splash_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SplashState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SplashState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SplashState()';
}


}

/// @nodoc
class $SplashStateCopyWith<$Res>  {
$SplashStateCopyWith(SplashState _, $Res Function(SplashState) __);
}


/// Adds pattern-matching-related methods to [SplashState].
extension SplashStatePatterns on SplashState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Initial value)?  initial,TResult Function( _CheckingServerHealth value)?  checkingServerHealth,TResult Function( _CheckedServerHealth value)?  checkedServerHealth,TResult Function( _CheckingSubscription value)?  checkingSubscription,TResult Function( _CheckedSubscription value)?  checkedSubscription,TResult Function( _Error value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _CheckingServerHealth() when checkingServerHealth != null:
return checkingServerHealth(_that);case _CheckedServerHealth() when checkedServerHealth != null:
return checkedServerHealth(_that);case _CheckingSubscription() when checkingSubscription != null:
return checkingSubscription(_that);case _CheckedSubscription() when checkedSubscription != null:
return checkedSubscription(_that);case _Error() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Initial value)  initial,required TResult Function( _CheckingServerHealth value)  checkingServerHealth,required TResult Function( _CheckedServerHealth value)  checkedServerHealth,required TResult Function( _CheckingSubscription value)  checkingSubscription,required TResult Function( _CheckedSubscription value)  checkedSubscription,required TResult Function( _Error value)  error,}){
final _that = this;
switch (_that) {
case _Initial():
return initial(_that);case _CheckingServerHealth():
return checkingServerHealth(_that);case _CheckedServerHealth():
return checkedServerHealth(_that);case _CheckingSubscription():
return checkingSubscription(_that);case _CheckedSubscription():
return checkedSubscription(_that);case _Error():
return error(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Initial value)?  initial,TResult? Function( _CheckingServerHealth value)?  checkingServerHealth,TResult? Function( _CheckedServerHealth value)?  checkedServerHealth,TResult? Function( _CheckingSubscription value)?  checkingSubscription,TResult? Function( _CheckedSubscription value)?  checkedSubscription,TResult? Function( _Error value)?  error,}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _CheckingServerHealth() when checkingServerHealth != null:
return checkingServerHealth(_that);case _CheckedServerHealth() when checkedServerHealth != null:
return checkedServerHealth(_that);case _CheckingSubscription() when checkingSubscription != null:
return checkingSubscription(_that);case _CheckedSubscription() when checkedSubscription != null:
return checkedSubscription(_that);case _Error() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  checkingServerHealth,TResult Function()?  checkedServerHealth,TResult Function()?  checkingSubscription,TResult Function( bool hasSubscription)?  checkedSubscription,TResult Function( String message)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _CheckingServerHealth() when checkingServerHealth != null:
return checkingServerHealth();case _CheckedServerHealth() when checkedServerHealth != null:
return checkedServerHealth();case _CheckingSubscription() when checkingSubscription != null:
return checkingSubscription();case _CheckedSubscription() when checkedSubscription != null:
return checkedSubscription(_that.hasSubscription);case _Error() when error != null:
return error(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  checkingServerHealth,required TResult Function()  checkedServerHealth,required TResult Function()  checkingSubscription,required TResult Function( bool hasSubscription)  checkedSubscription,required TResult Function( String message)  error,}) {final _that = this;
switch (_that) {
case _Initial():
return initial();case _CheckingServerHealth():
return checkingServerHealth();case _CheckedServerHealth():
return checkedServerHealth();case _CheckingSubscription():
return checkingSubscription();case _CheckedSubscription():
return checkedSubscription(_that.hasSubscription);case _Error():
return error(_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  checkingServerHealth,TResult? Function()?  checkedServerHealth,TResult? Function()?  checkingSubscription,TResult? Function( bool hasSubscription)?  checkedSubscription,TResult? Function( String message)?  error,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _CheckingServerHealth() when checkingServerHealth != null:
return checkingServerHealth();case _CheckedServerHealth() when checkedServerHealth != null:
return checkedServerHealth();case _CheckingSubscription() when checkingSubscription != null:
return checkingSubscription();case _CheckedSubscription() when checkedSubscription != null:
return checkedSubscription(_that.hasSubscription);case _Error() when error != null:
return error(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements SplashState {
  const _Initial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SplashState.initial()';
}


}




/// @nodoc


class _CheckingServerHealth implements SplashState {
  const _CheckingServerHealth();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CheckingServerHealth);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SplashState.checkingServerHealth()';
}


}




/// @nodoc


class _CheckedServerHealth implements SplashState {
  const _CheckedServerHealth();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CheckedServerHealth);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SplashState.checkedServerHealth()';
}


}




/// @nodoc


class _CheckingSubscription implements SplashState {
  const _CheckingSubscription();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CheckingSubscription);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SplashState.checkingSubscription()';
}


}




/// @nodoc


class _CheckedSubscription implements SplashState {
  const _CheckedSubscription(this.hasSubscription);
  

 final  bool hasSubscription;

/// Create a copy of SplashState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CheckedSubscriptionCopyWith<_CheckedSubscription> get copyWith => __$CheckedSubscriptionCopyWithImpl<_CheckedSubscription>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CheckedSubscription&&(identical(other.hasSubscription, hasSubscription) || other.hasSubscription == hasSubscription));
}


@override
int get hashCode => Object.hash(runtimeType,hasSubscription);

@override
String toString() {
  return 'SplashState.checkedSubscription(hasSubscription: $hasSubscription)';
}


}

/// @nodoc
abstract mixin class _$CheckedSubscriptionCopyWith<$Res> implements $SplashStateCopyWith<$Res> {
  factory _$CheckedSubscriptionCopyWith(_CheckedSubscription value, $Res Function(_CheckedSubscription) _then) = __$CheckedSubscriptionCopyWithImpl;
@useResult
$Res call({
 bool hasSubscription
});




}
/// @nodoc
class __$CheckedSubscriptionCopyWithImpl<$Res>
    implements _$CheckedSubscriptionCopyWith<$Res> {
  __$CheckedSubscriptionCopyWithImpl(this._self, this._then);

  final _CheckedSubscription _self;
  final $Res Function(_CheckedSubscription) _then;

/// Create a copy of SplashState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? hasSubscription = null,}) {
  return _then(_CheckedSubscription(
null == hasSubscription ? _self.hasSubscription : hasSubscription // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class _Error implements SplashState {
  const _Error(this.message);
  

 final  String message;

/// Create a copy of SplashState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ErrorCopyWith<_Error> get copyWith => __$ErrorCopyWithImpl<_Error>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Error&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'SplashState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class _$ErrorCopyWith<$Res> implements $SplashStateCopyWith<$Res> {
  factory _$ErrorCopyWith(_Error value, $Res Function(_Error) _then) = __$ErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$ErrorCopyWithImpl<$Res>
    implements _$ErrorCopyWith<$Res> {
  __$ErrorCopyWithImpl(this._self, this._then);

  final _Error _self;
  final $Res Function(_Error) _then;

/// Create a copy of SplashState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_Error(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
