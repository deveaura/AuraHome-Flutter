// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'enable_2fa_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Enable2faResponse {

 String get method; String get message;
/// Create a copy of Enable2faResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$Enable2faResponseCopyWith<Enable2faResponse> get copyWith => _$Enable2faResponseCopyWithImpl<Enable2faResponse>(this as Enable2faResponse, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Enable2faResponse&&(identical(other.method, method) || other.method == method)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,method,message);

@override
String toString() {
  return 'Enable2faResponse(method: $method, message: $message)';
}


}

/// @nodoc
abstract mixin class $Enable2faResponseCopyWith<$Res>  {
  factory $Enable2faResponseCopyWith(Enable2faResponse value, $Res Function(Enable2faResponse) _then) = _$Enable2faResponseCopyWithImpl;
@useResult
$Res call({
 String method, String message
});




}
/// @nodoc
class _$Enable2faResponseCopyWithImpl<$Res>
    implements $Enable2faResponseCopyWith<$Res> {
  _$Enable2faResponseCopyWithImpl(this._self, this._then);

  final Enable2faResponse _self;
  final $Res Function(Enable2faResponse) _then;

/// Create a copy of Enable2faResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? method = null,Object? message = null,}) {
  return _then(_self.copyWith(
method: null == method ? _self.method : method // ignore: cast_nullable_to_non_nullable
as String,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [Enable2faResponse].
extension Enable2faResponsePatterns on Enable2faResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( Enable2faEmailResponse value)?  email,TResult Function( Enable2faAppResponse value)?  app,required TResult orElse(),}){
final _that = this;
switch (_that) {
case Enable2faEmailResponse() when email != null:
return email(_that);case Enable2faAppResponse() when app != null:
return app(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( Enable2faEmailResponse value)  email,required TResult Function( Enable2faAppResponse value)  app,}){
final _that = this;
switch (_that) {
case Enable2faEmailResponse():
return email(_that);case Enable2faAppResponse():
return app(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( Enable2faEmailResponse value)?  email,TResult? Function( Enable2faAppResponse value)?  app,}){
final _that = this;
switch (_that) {
case Enable2faEmailResponse() when email != null:
return email(_that);case Enable2faAppResponse() when app != null:
return app(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String method,  String message)?  email,TResult Function( String method,  String secret,  String qrCodeUrl,  List<String> recoveryCodes,  String message,  bool requiresConfirmation)?  app,required TResult orElse(),}) {final _that = this;
switch (_that) {
case Enable2faEmailResponse() when email != null:
return email(_that.method,_that.message);case Enable2faAppResponse() when app != null:
return app(_that.method,_that.secret,_that.qrCodeUrl,_that.recoveryCodes,_that.message,_that.requiresConfirmation);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String method,  String message)  email,required TResult Function( String method,  String secret,  String qrCodeUrl,  List<String> recoveryCodes,  String message,  bool requiresConfirmation)  app,}) {final _that = this;
switch (_that) {
case Enable2faEmailResponse():
return email(_that.method,_that.message);case Enable2faAppResponse():
return app(_that.method,_that.secret,_that.qrCodeUrl,_that.recoveryCodes,_that.message,_that.requiresConfirmation);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String method,  String message)?  email,TResult? Function( String method,  String secret,  String qrCodeUrl,  List<String> recoveryCodes,  String message,  bool requiresConfirmation)?  app,}) {final _that = this;
switch (_that) {
case Enable2faEmailResponse() when email != null:
return email(_that.method,_that.message);case Enable2faAppResponse() when app != null:
return app(_that.method,_that.secret,_that.qrCodeUrl,_that.recoveryCodes,_that.message,_that.requiresConfirmation);case _:
  return null;

}
}

}

/// @nodoc


class Enable2faEmailResponse extends Enable2faResponse {
  const Enable2faEmailResponse({required this.method, required this.message}): super._();
  

@override final  String method;
@override final  String message;

/// Create a copy of Enable2faResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$Enable2faEmailResponseCopyWith<Enable2faEmailResponse> get copyWith => _$Enable2faEmailResponseCopyWithImpl<Enable2faEmailResponse>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Enable2faEmailResponse&&(identical(other.method, method) || other.method == method)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,method,message);

@override
String toString() {
  return 'Enable2faResponse.email(method: $method, message: $message)';
}


}

/// @nodoc
abstract mixin class $Enable2faEmailResponseCopyWith<$Res> implements $Enable2faResponseCopyWith<$Res> {
  factory $Enable2faEmailResponseCopyWith(Enable2faEmailResponse value, $Res Function(Enable2faEmailResponse) _then) = _$Enable2faEmailResponseCopyWithImpl;
@override @useResult
$Res call({
 String method, String message
});




}
/// @nodoc
class _$Enable2faEmailResponseCopyWithImpl<$Res>
    implements $Enable2faEmailResponseCopyWith<$Res> {
  _$Enable2faEmailResponseCopyWithImpl(this._self, this._then);

  final Enable2faEmailResponse _self;
  final $Res Function(Enable2faEmailResponse) _then;

/// Create a copy of Enable2faResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? method = null,Object? message = null,}) {
  return _then(Enable2faEmailResponse(
method: null == method ? _self.method : method // ignore: cast_nullable_to_non_nullable
as String,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class Enable2faAppResponse extends Enable2faResponse {
  const Enable2faAppResponse({required this.method, required this.secret, required this.qrCodeUrl, required final  List<String> recoveryCodes, required this.message, required this.requiresConfirmation}): _recoveryCodes = recoveryCodes,super._();
  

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
 final  bool requiresConfirmation;

/// Create a copy of Enable2faResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$Enable2faAppResponseCopyWith<Enable2faAppResponse> get copyWith => _$Enable2faAppResponseCopyWithImpl<Enable2faAppResponse>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Enable2faAppResponse&&(identical(other.method, method) || other.method == method)&&(identical(other.secret, secret) || other.secret == secret)&&(identical(other.qrCodeUrl, qrCodeUrl) || other.qrCodeUrl == qrCodeUrl)&&const DeepCollectionEquality().equals(other._recoveryCodes, _recoveryCodes)&&(identical(other.message, message) || other.message == message)&&(identical(other.requiresConfirmation, requiresConfirmation) || other.requiresConfirmation == requiresConfirmation));
}


@override
int get hashCode => Object.hash(runtimeType,method,secret,qrCodeUrl,const DeepCollectionEquality().hash(_recoveryCodes),message,requiresConfirmation);

@override
String toString() {
  return 'Enable2faResponse.app(method: $method, secret: $secret, qrCodeUrl: $qrCodeUrl, recoveryCodes: $recoveryCodes, message: $message, requiresConfirmation: $requiresConfirmation)';
}


}

/// @nodoc
abstract mixin class $Enable2faAppResponseCopyWith<$Res> implements $Enable2faResponseCopyWith<$Res> {
  factory $Enable2faAppResponseCopyWith(Enable2faAppResponse value, $Res Function(Enable2faAppResponse) _then) = _$Enable2faAppResponseCopyWithImpl;
@override @useResult
$Res call({
 String method, String secret, String qrCodeUrl, List<String> recoveryCodes, String message, bool requiresConfirmation
});




}
/// @nodoc
class _$Enable2faAppResponseCopyWithImpl<$Res>
    implements $Enable2faAppResponseCopyWith<$Res> {
  _$Enable2faAppResponseCopyWithImpl(this._self, this._then);

  final Enable2faAppResponse _self;
  final $Res Function(Enable2faAppResponse) _then;

/// Create a copy of Enable2faResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? method = null,Object? secret = null,Object? qrCodeUrl = null,Object? recoveryCodes = null,Object? message = null,Object? requiresConfirmation = null,}) {
  return _then(Enable2faAppResponse(
method: null == method ? _self.method : method // ignore: cast_nullable_to_non_nullable
as String,secret: null == secret ? _self.secret : secret // ignore: cast_nullable_to_non_nullable
as String,qrCodeUrl: null == qrCodeUrl ? _self.qrCodeUrl : qrCodeUrl // ignore: cast_nullable_to_non_nullable
as String,recoveryCodes: null == recoveryCodes ? _self._recoveryCodes : recoveryCodes // ignore: cast_nullable_to_non_nullable
as List<String>,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,requiresConfirmation: null == requiresConfirmation ? _self.requiresConfirmation : requiresConfirmation // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
