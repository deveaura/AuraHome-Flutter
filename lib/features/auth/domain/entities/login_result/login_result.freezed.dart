// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'login_result.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LoginResult {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoginResult);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'LoginResult()';
}


}

/// @nodoc
class $LoginResultCopyWith<$Res>  {
$LoginResultCopyWith(LoginResult _, $Res Function(LoginResult) __);
}


/// Adds pattern-matching-related methods to [LoginResult].
extension LoginResultPatterns on LoginResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( LoginSuccess value)?  authenticated,TResult Function( TwoFactorRequired value)?  twoFactorRequired,TResult Function( EmailVerificationRequired value)?  emailVerificationRequired,required TResult orElse(),}){
final _that = this;
switch (_that) {
case LoginSuccess() when authenticated != null:
return authenticated(_that);case TwoFactorRequired() when twoFactorRequired != null:
return twoFactorRequired(_that);case EmailVerificationRequired() when emailVerificationRequired != null:
return emailVerificationRequired(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( LoginSuccess value)  authenticated,required TResult Function( TwoFactorRequired value)  twoFactorRequired,required TResult Function( EmailVerificationRequired value)  emailVerificationRequired,}){
final _that = this;
switch (_that) {
case LoginSuccess():
return authenticated(_that);case TwoFactorRequired():
return twoFactorRequired(_that);case EmailVerificationRequired():
return emailVerificationRequired(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( LoginSuccess value)?  authenticated,TResult? Function( TwoFactorRequired value)?  twoFactorRequired,TResult? Function( EmailVerificationRequired value)?  emailVerificationRequired,}){
final _that = this;
switch (_that) {
case LoginSuccess() when authenticated != null:
return authenticated(_that);case TwoFactorRequired() when twoFactorRequired != null:
return twoFactorRequired(_that);case EmailVerificationRequired() when emailVerificationRequired != null:
return emailVerificationRequired(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( User user,  AuthTokens tokens)?  authenticated,TResult Function( int userId,  String twoFactorMethod,  String message)?  twoFactorRequired,TResult Function( int userId,  String message)?  emailVerificationRequired,required TResult orElse(),}) {final _that = this;
switch (_that) {
case LoginSuccess() when authenticated != null:
return authenticated(_that.user,_that.tokens);case TwoFactorRequired() when twoFactorRequired != null:
return twoFactorRequired(_that.userId,_that.twoFactorMethod,_that.message);case EmailVerificationRequired() when emailVerificationRequired != null:
return emailVerificationRequired(_that.userId,_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( User user,  AuthTokens tokens)  authenticated,required TResult Function( int userId,  String twoFactorMethod,  String message)  twoFactorRequired,required TResult Function( int userId,  String message)  emailVerificationRequired,}) {final _that = this;
switch (_that) {
case LoginSuccess():
return authenticated(_that.user,_that.tokens);case TwoFactorRequired():
return twoFactorRequired(_that.userId,_that.twoFactorMethod,_that.message);case EmailVerificationRequired():
return emailVerificationRequired(_that.userId,_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( User user,  AuthTokens tokens)?  authenticated,TResult? Function( int userId,  String twoFactorMethod,  String message)?  twoFactorRequired,TResult? Function( int userId,  String message)?  emailVerificationRequired,}) {final _that = this;
switch (_that) {
case LoginSuccess() when authenticated != null:
return authenticated(_that.user,_that.tokens);case TwoFactorRequired() when twoFactorRequired != null:
return twoFactorRequired(_that.userId,_that.twoFactorMethod,_that.message);case EmailVerificationRequired() when emailVerificationRequired != null:
return emailVerificationRequired(_that.userId,_that.message);case _:
  return null;

}
}

}

/// @nodoc


class LoginSuccess implements LoginResult {
  const LoginSuccess({required this.user, required this.tokens});
  

 final  User user;
 final  AuthTokens tokens;

/// Create a copy of LoginResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoginSuccessCopyWith<LoginSuccess> get copyWith => _$LoginSuccessCopyWithImpl<LoginSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoginSuccess&&(identical(other.user, user) || other.user == user)&&(identical(other.tokens, tokens) || other.tokens == tokens));
}


@override
int get hashCode => Object.hash(runtimeType,user,tokens);

@override
String toString() {
  return 'LoginResult.authenticated(user: $user, tokens: $tokens)';
}


}

/// @nodoc
abstract mixin class $LoginSuccessCopyWith<$Res> implements $LoginResultCopyWith<$Res> {
  factory $LoginSuccessCopyWith(LoginSuccess value, $Res Function(LoginSuccess) _then) = _$LoginSuccessCopyWithImpl;
@useResult
$Res call({
 User user, AuthTokens tokens
});




}
/// @nodoc
class _$LoginSuccessCopyWithImpl<$Res>
    implements $LoginSuccessCopyWith<$Res> {
  _$LoginSuccessCopyWithImpl(this._self, this._then);

  final LoginSuccess _self;
  final $Res Function(LoginSuccess) _then;

/// Create a copy of LoginResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? user = null,Object? tokens = null,}) {
  return _then(LoginSuccess(
user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as User,tokens: null == tokens ? _self.tokens : tokens // ignore: cast_nullable_to_non_nullable
as AuthTokens,
  ));
}


}

/// @nodoc


class TwoFactorRequired implements LoginResult {
  const TwoFactorRequired({required this.userId, required this.twoFactorMethod, required this.message});
  

 final  int userId;
 final  String twoFactorMethod;
 final  String message;

/// Create a copy of LoginResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TwoFactorRequiredCopyWith<TwoFactorRequired> get copyWith => _$TwoFactorRequiredCopyWithImpl<TwoFactorRequired>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TwoFactorRequired&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.twoFactorMethod, twoFactorMethod) || other.twoFactorMethod == twoFactorMethod)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,userId,twoFactorMethod,message);

@override
String toString() {
  return 'LoginResult.twoFactorRequired(userId: $userId, twoFactorMethod: $twoFactorMethod, message: $message)';
}


}

/// @nodoc
abstract mixin class $TwoFactorRequiredCopyWith<$Res> implements $LoginResultCopyWith<$Res> {
  factory $TwoFactorRequiredCopyWith(TwoFactorRequired value, $Res Function(TwoFactorRequired) _then) = _$TwoFactorRequiredCopyWithImpl;
@useResult
$Res call({
 int userId, String twoFactorMethod, String message
});




}
/// @nodoc
class _$TwoFactorRequiredCopyWithImpl<$Res>
    implements $TwoFactorRequiredCopyWith<$Res> {
  _$TwoFactorRequiredCopyWithImpl(this._self, this._then);

  final TwoFactorRequired _self;
  final $Res Function(TwoFactorRequired) _then;

/// Create a copy of LoginResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? userId = null,Object? twoFactorMethod = null,Object? message = null,}) {
  return _then(TwoFactorRequired(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int,twoFactorMethod: null == twoFactorMethod ? _self.twoFactorMethod : twoFactorMethod // ignore: cast_nullable_to_non_nullable
as String,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class EmailVerificationRequired implements LoginResult {
  const EmailVerificationRequired({required this.userId, required this.message});
  

 final  int userId;
 final  String message;

/// Create a copy of LoginResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EmailVerificationRequiredCopyWith<EmailVerificationRequired> get copyWith => _$EmailVerificationRequiredCopyWithImpl<EmailVerificationRequired>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EmailVerificationRequired&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,userId,message);

@override
String toString() {
  return 'LoginResult.emailVerificationRequired(userId: $userId, message: $message)';
}


}

/// @nodoc
abstract mixin class $EmailVerificationRequiredCopyWith<$Res> implements $LoginResultCopyWith<$Res> {
  factory $EmailVerificationRequiredCopyWith(EmailVerificationRequired value, $Res Function(EmailVerificationRequired) _then) = _$EmailVerificationRequiredCopyWithImpl;
@useResult
$Res call({
 int userId, String message
});




}
/// @nodoc
class _$EmailVerificationRequiredCopyWithImpl<$Res>
    implements $EmailVerificationRequiredCopyWith<$Res> {
  _$EmailVerificationRequiredCopyWithImpl(this._self, this._then);

  final EmailVerificationRequired _self;
  final $Res Function(EmailVerificationRequired) _then;

/// Create a copy of LoginResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? userId = null,Object? message = null,}) {
  return _then(EmailVerificationRequired(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
