// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'enable_2fa_result.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Enable2faResult {

 String get method; String get message;
/// Create a copy of Enable2faResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$Enable2faResultCopyWith<Enable2faResult> get copyWith => _$Enable2faResultCopyWithImpl<Enable2faResult>(this as Enable2faResult, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Enable2faResult&&(identical(other.method, method) || other.method == method)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,method,message);

@override
String toString() {
  return 'Enable2faResult(method: $method, message: $message)';
}


}

/// @nodoc
abstract mixin class $Enable2faResultCopyWith<$Res>  {
  factory $Enable2faResultCopyWith(Enable2faResult value, $Res Function(Enable2faResult) _then) = _$Enable2faResultCopyWithImpl;
@useResult
$Res call({
 String method, String message
});




}
/// @nodoc
class _$Enable2faResultCopyWithImpl<$Res>
    implements $Enable2faResultCopyWith<$Res> {
  _$Enable2faResultCopyWithImpl(this._self, this._then);

  final Enable2faResult _self;
  final $Res Function(Enable2faResult) _then;

/// Create a copy of Enable2faResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? method = null,Object? message = null,}) {
  return _then(_self.copyWith(
method: null == method ? _self.method : method // ignore: cast_nullable_to_non_nullable
as String,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [Enable2faResult].
extension Enable2faResultPatterns on Enable2faResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( Enable2faEmailEnabled value)?  emailEnabled,TResult Function( Enable2faAppSetupRequired value)?  appSetupRequired,required TResult orElse(),}){
final _that = this;
switch (_that) {
case Enable2faEmailEnabled() when emailEnabled != null:
return emailEnabled(_that);case Enable2faAppSetupRequired() when appSetupRequired != null:
return appSetupRequired(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( Enable2faEmailEnabled value)  emailEnabled,required TResult Function( Enable2faAppSetupRequired value)  appSetupRequired,}){
final _that = this;
switch (_that) {
case Enable2faEmailEnabled():
return emailEnabled(_that);case Enable2faAppSetupRequired():
return appSetupRequired(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( Enable2faEmailEnabled value)?  emailEnabled,TResult? Function( Enable2faAppSetupRequired value)?  appSetupRequired,}){
final _that = this;
switch (_that) {
case Enable2faEmailEnabled() when emailEnabled != null:
return emailEnabled(_that);case Enable2faAppSetupRequired() when appSetupRequired != null:
return appSetupRequired(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String method,  String message)?  emailEnabled,TResult Function( String method,  String secret,  String qrCodeUrl,  List<String> recoveryCodes,  String message)?  appSetupRequired,required TResult orElse(),}) {final _that = this;
switch (_that) {
case Enable2faEmailEnabled() when emailEnabled != null:
return emailEnabled(_that.method,_that.message);case Enable2faAppSetupRequired() when appSetupRequired != null:
return appSetupRequired(_that.method,_that.secret,_that.qrCodeUrl,_that.recoveryCodes,_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String method,  String message)  emailEnabled,required TResult Function( String method,  String secret,  String qrCodeUrl,  List<String> recoveryCodes,  String message)  appSetupRequired,}) {final _that = this;
switch (_that) {
case Enable2faEmailEnabled():
return emailEnabled(_that.method,_that.message);case Enable2faAppSetupRequired():
return appSetupRequired(_that.method,_that.secret,_that.qrCodeUrl,_that.recoveryCodes,_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String method,  String message)?  emailEnabled,TResult? Function( String method,  String secret,  String qrCodeUrl,  List<String> recoveryCodes,  String message)?  appSetupRequired,}) {final _that = this;
switch (_that) {
case Enable2faEmailEnabled() when emailEnabled != null:
return emailEnabled(_that.method,_that.message);case Enable2faAppSetupRequired() when appSetupRequired != null:
return appSetupRequired(_that.method,_that.secret,_that.qrCodeUrl,_that.recoveryCodes,_that.message);case _:
  return null;

}
}

}

/// @nodoc


class Enable2faEmailEnabled implements Enable2faResult {
  const Enable2faEmailEnabled({required this.method, required this.message});
  

@override final  String method;
@override final  String message;

/// Create a copy of Enable2faResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$Enable2faEmailEnabledCopyWith<Enable2faEmailEnabled> get copyWith => _$Enable2faEmailEnabledCopyWithImpl<Enable2faEmailEnabled>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Enable2faEmailEnabled&&(identical(other.method, method) || other.method == method)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,method,message);

@override
String toString() {
  return 'Enable2faResult.emailEnabled(method: $method, message: $message)';
}


}

/// @nodoc
abstract mixin class $Enable2faEmailEnabledCopyWith<$Res> implements $Enable2faResultCopyWith<$Res> {
  factory $Enable2faEmailEnabledCopyWith(Enable2faEmailEnabled value, $Res Function(Enable2faEmailEnabled) _then) = _$Enable2faEmailEnabledCopyWithImpl;
@override @useResult
$Res call({
 String method, String message
});




}
/// @nodoc
class _$Enable2faEmailEnabledCopyWithImpl<$Res>
    implements $Enable2faEmailEnabledCopyWith<$Res> {
  _$Enable2faEmailEnabledCopyWithImpl(this._self, this._then);

  final Enable2faEmailEnabled _self;
  final $Res Function(Enable2faEmailEnabled) _then;

/// Create a copy of Enable2faResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? method = null,Object? message = null,}) {
  return _then(Enable2faEmailEnabled(
method: null == method ? _self.method : method // ignore: cast_nullable_to_non_nullable
as String,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class Enable2faAppSetupRequired implements Enable2faResult {
  const Enable2faAppSetupRequired({required this.method, required this.secret, required this.qrCodeUrl, required final  List<String> recoveryCodes, required this.message}): _recoveryCodes = recoveryCodes;
  

@override final  String method;
 final  String secret;
 final  String qrCodeUrl;
 final  List<String> _recoveryCodes;
 List<String> get recoveryCodes {
  if (_recoveryCodes is EqualUnmodifiableListView) return _recoveryCodes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_recoveryCodes);
}

@override final  String message;

/// Create a copy of Enable2faResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$Enable2faAppSetupRequiredCopyWith<Enable2faAppSetupRequired> get copyWith => _$Enable2faAppSetupRequiredCopyWithImpl<Enable2faAppSetupRequired>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Enable2faAppSetupRequired&&(identical(other.method, method) || other.method == method)&&(identical(other.secret, secret) || other.secret == secret)&&(identical(other.qrCodeUrl, qrCodeUrl) || other.qrCodeUrl == qrCodeUrl)&&const DeepCollectionEquality().equals(other._recoveryCodes, _recoveryCodes)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,method,secret,qrCodeUrl,const DeepCollectionEquality().hash(_recoveryCodes),message);

@override
String toString() {
  return 'Enable2faResult.appSetupRequired(method: $method, secret: $secret, qrCodeUrl: $qrCodeUrl, recoveryCodes: $recoveryCodes, message: $message)';
}


}

/// @nodoc
abstract mixin class $Enable2faAppSetupRequiredCopyWith<$Res> implements $Enable2faResultCopyWith<$Res> {
  factory $Enable2faAppSetupRequiredCopyWith(Enable2faAppSetupRequired value, $Res Function(Enable2faAppSetupRequired) _then) = _$Enable2faAppSetupRequiredCopyWithImpl;
@override @useResult
$Res call({
 String method, String secret, String qrCodeUrl, List<String> recoveryCodes, String message
});




}
/// @nodoc
class _$Enable2faAppSetupRequiredCopyWithImpl<$Res>
    implements $Enable2faAppSetupRequiredCopyWith<$Res> {
  _$Enable2faAppSetupRequiredCopyWithImpl(this._self, this._then);

  final Enable2faAppSetupRequired _self;
  final $Res Function(Enable2faAppSetupRequired) _then;

/// Create a copy of Enable2faResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? method = null,Object? secret = null,Object? qrCodeUrl = null,Object? recoveryCodes = null,Object? message = null,}) {
  return _then(Enable2faAppSetupRequired(
method: null == method ? _self.method : method // ignore: cast_nullable_to_non_nullable
as String,secret: null == secret ? _self.secret : secret // ignore: cast_nullable_to_non_nullable
as String,qrCodeUrl: null == qrCodeUrl ? _self.qrCodeUrl : qrCodeUrl // ignore: cast_nullable_to_non_nullable
as String,recoveryCodes: null == recoveryCodes ? _self._recoveryCodes : recoveryCodes // ignore: cast_nullable_to_non_nullable
as List<String>,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
