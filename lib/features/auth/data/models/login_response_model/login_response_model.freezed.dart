// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'login_response_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LoginResponseModel implements DiagnosticableTreeMixin {




@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'LoginResponseModel'))
    ;
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoginResponseModel);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'LoginResponseModel()';
}


}

/// @nodoc
class $LoginResponseModelCopyWith<$Res>  {
$LoginResponseModelCopyWith(LoginResponseModel _, $Res Function(LoginResponseModel) __);
}


/// Adds pattern-matching-related methods to [LoginResponseModel].
extension LoginResponseModelPatterns on LoginResponseModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( LoginSuccessModel value)?  success,TResult Function( TwoFactorRequiredModel value)?  twoFactorRequired,TResult Function( EmailVerificationRequired value)?  emailVerificationRequired,required TResult orElse(),}){
final _that = this;
switch (_that) {
case LoginSuccessModel() when success != null:
return success(_that);case TwoFactorRequiredModel() when twoFactorRequired != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( LoginSuccessModel value)  success,required TResult Function( TwoFactorRequiredModel value)  twoFactorRequired,required TResult Function( EmailVerificationRequired value)  emailVerificationRequired,}){
final _that = this;
switch (_that) {
case LoginSuccessModel():
return success(_that);case TwoFactorRequiredModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( LoginSuccessModel value)?  success,TResult? Function( TwoFactorRequiredModel value)?  twoFactorRequired,TResult? Function( EmailVerificationRequired value)?  emailVerificationRequired,}){
final _that = this;
switch (_that) {
case LoginSuccessModel() when success != null:
return success(_that);case TwoFactorRequiredModel() when twoFactorRequired != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( UserModel user,  AuthTokensModel tokens)?  success,TResult Function( bool requires2fa,  String twoFactorMethod,  int userId,  String message)?  twoFactorRequired,TResult Function( bool requiresEmailVerification,  int userId,  String message)?  emailVerificationRequired,required TResult orElse(),}) {final _that = this;
switch (_that) {
case LoginSuccessModel() when success != null:
return success(_that.user,_that.tokens);case TwoFactorRequiredModel() when twoFactorRequired != null:
return twoFactorRequired(_that.requires2fa,_that.twoFactorMethod,_that.userId,_that.message);case EmailVerificationRequired() when emailVerificationRequired != null:
return emailVerificationRequired(_that.requiresEmailVerification,_that.userId,_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( UserModel user,  AuthTokensModel tokens)  success,required TResult Function( bool requires2fa,  String twoFactorMethod,  int userId,  String message)  twoFactorRequired,required TResult Function( bool requiresEmailVerification,  int userId,  String message)  emailVerificationRequired,}) {final _that = this;
switch (_that) {
case LoginSuccessModel():
return success(_that.user,_that.tokens);case TwoFactorRequiredModel():
return twoFactorRequired(_that.requires2fa,_that.twoFactorMethod,_that.userId,_that.message);case EmailVerificationRequired():
return emailVerificationRequired(_that.requiresEmailVerification,_that.userId,_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( UserModel user,  AuthTokensModel tokens)?  success,TResult? Function( bool requires2fa,  String twoFactorMethod,  int userId,  String message)?  twoFactorRequired,TResult? Function( bool requiresEmailVerification,  int userId,  String message)?  emailVerificationRequired,}) {final _that = this;
switch (_that) {
case LoginSuccessModel() when success != null:
return success(_that.user,_that.tokens);case TwoFactorRequiredModel() when twoFactorRequired != null:
return twoFactorRequired(_that.requires2fa,_that.twoFactorMethod,_that.userId,_that.message);case EmailVerificationRequired() when emailVerificationRequired != null:
return emailVerificationRequired(_that.requiresEmailVerification,_that.userId,_that.message);case _:
  return null;

}
}

}

/// @nodoc


class LoginSuccessModel extends LoginResponseModel with DiagnosticableTreeMixin {
  const LoginSuccessModel({required this.user, required this.tokens}): super._();
  

 final  UserModel user;
 final  AuthTokensModel tokens;

/// Create a copy of LoginResponseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoginSuccessModelCopyWith<LoginSuccessModel> get copyWith => _$LoginSuccessModelCopyWithImpl<LoginSuccessModel>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'LoginResponseModel.success'))
    ..add(DiagnosticsProperty('user', user))..add(DiagnosticsProperty('tokens', tokens));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoginSuccessModel&&(identical(other.user, user) || other.user == user)&&(identical(other.tokens, tokens) || other.tokens == tokens));
}


@override
int get hashCode => Object.hash(runtimeType,user,tokens);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'LoginResponseModel.success(user: $user, tokens: $tokens)';
}


}

/// @nodoc
abstract mixin class $LoginSuccessModelCopyWith<$Res> implements $LoginResponseModelCopyWith<$Res> {
  factory $LoginSuccessModelCopyWith(LoginSuccessModel value, $Res Function(LoginSuccessModel) _then) = _$LoginSuccessModelCopyWithImpl;
@useResult
$Res call({
 UserModel user, AuthTokensModel tokens
});


$UserModelCopyWith<$Res> get user;$AuthTokensModelCopyWith<$Res> get tokens;

}
/// @nodoc
class _$LoginSuccessModelCopyWithImpl<$Res>
    implements $LoginSuccessModelCopyWith<$Res> {
  _$LoginSuccessModelCopyWithImpl(this._self, this._then);

  final LoginSuccessModel _self;
  final $Res Function(LoginSuccessModel) _then;

/// Create a copy of LoginResponseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? user = null,Object? tokens = null,}) {
  return _then(LoginSuccessModel(
user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as UserModel,tokens: null == tokens ? _self.tokens : tokens // ignore: cast_nullable_to_non_nullable
as AuthTokensModel,
  ));
}

/// Create a copy of LoginResponseModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserModelCopyWith<$Res> get user {
  
  return $UserModelCopyWith<$Res>(_self.user, (value) {
    return _then(_self.copyWith(user: value));
  });
}/// Create a copy of LoginResponseModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AuthTokensModelCopyWith<$Res> get tokens {
  
  return $AuthTokensModelCopyWith<$Res>(_self.tokens, (value) {
    return _then(_self.copyWith(tokens: value));
  });
}
}

/// @nodoc


class TwoFactorRequiredModel extends LoginResponseModel with DiagnosticableTreeMixin {
  const TwoFactorRequiredModel({required this.requires2fa, required this.twoFactorMethod, required this.userId, required this.message}): super._();
  

 final  bool requires2fa;
 final  String twoFactorMethod;
 final  int userId;
 final  String message;

/// Create a copy of LoginResponseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TwoFactorRequiredModelCopyWith<TwoFactorRequiredModel> get copyWith => _$TwoFactorRequiredModelCopyWithImpl<TwoFactorRequiredModel>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'LoginResponseModel.twoFactorRequired'))
    ..add(DiagnosticsProperty('requires2fa', requires2fa))..add(DiagnosticsProperty('twoFactorMethod', twoFactorMethod))..add(DiagnosticsProperty('userId', userId))..add(DiagnosticsProperty('message', message));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TwoFactorRequiredModel&&(identical(other.requires2fa, requires2fa) || other.requires2fa == requires2fa)&&(identical(other.twoFactorMethod, twoFactorMethod) || other.twoFactorMethod == twoFactorMethod)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,requires2fa,twoFactorMethod,userId,message);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'LoginResponseModel.twoFactorRequired(requires2fa: $requires2fa, twoFactorMethod: $twoFactorMethod, userId: $userId, message: $message)';
}


}

/// @nodoc
abstract mixin class $TwoFactorRequiredModelCopyWith<$Res> implements $LoginResponseModelCopyWith<$Res> {
  factory $TwoFactorRequiredModelCopyWith(TwoFactorRequiredModel value, $Res Function(TwoFactorRequiredModel) _then) = _$TwoFactorRequiredModelCopyWithImpl;
@useResult
$Res call({
 bool requires2fa, String twoFactorMethod, int userId, String message
});




}
/// @nodoc
class _$TwoFactorRequiredModelCopyWithImpl<$Res>
    implements $TwoFactorRequiredModelCopyWith<$Res> {
  _$TwoFactorRequiredModelCopyWithImpl(this._self, this._then);

  final TwoFactorRequiredModel _self;
  final $Res Function(TwoFactorRequiredModel) _then;

/// Create a copy of LoginResponseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? requires2fa = null,Object? twoFactorMethod = null,Object? userId = null,Object? message = null,}) {
  return _then(TwoFactorRequiredModel(
requires2fa: null == requires2fa ? _self.requires2fa : requires2fa // ignore: cast_nullable_to_non_nullable
as bool,twoFactorMethod: null == twoFactorMethod ? _self.twoFactorMethod : twoFactorMethod // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class EmailVerificationRequired extends LoginResponseModel with DiagnosticableTreeMixin {
  const EmailVerificationRequired({required this.requiresEmailVerification, required this.userId, required this.message}): super._();
  

 final  bool requiresEmailVerification;
 final  int userId;
 final  String message;

/// Create a copy of LoginResponseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EmailVerificationRequiredCopyWith<EmailVerificationRequired> get copyWith => _$EmailVerificationRequiredCopyWithImpl<EmailVerificationRequired>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'LoginResponseModel.emailVerificationRequired'))
    ..add(DiagnosticsProperty('requiresEmailVerification', requiresEmailVerification))..add(DiagnosticsProperty('userId', userId))..add(DiagnosticsProperty('message', message));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EmailVerificationRequired&&(identical(other.requiresEmailVerification, requiresEmailVerification) || other.requiresEmailVerification == requiresEmailVerification)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,requiresEmailVerification,userId,message);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'LoginResponseModel.emailVerificationRequired(requiresEmailVerification: $requiresEmailVerification, userId: $userId, message: $message)';
}


}

/// @nodoc
abstract mixin class $EmailVerificationRequiredCopyWith<$Res> implements $LoginResponseModelCopyWith<$Res> {
  factory $EmailVerificationRequiredCopyWith(EmailVerificationRequired value, $Res Function(EmailVerificationRequired) _then) = _$EmailVerificationRequiredCopyWithImpl;
@useResult
$Res call({
 bool requiresEmailVerification, int userId, String message
});




}
/// @nodoc
class _$EmailVerificationRequiredCopyWithImpl<$Res>
    implements $EmailVerificationRequiredCopyWith<$Res> {
  _$EmailVerificationRequiredCopyWithImpl(this._self, this._then);

  final EmailVerificationRequired _self;
  final $Res Function(EmailVerificationRequired) _then;

/// Create a copy of LoginResponseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? requiresEmailVerification = null,Object? userId = null,Object? message = null,}) {
  return _then(EmailVerificationRequired(
requiresEmailVerification: null == requiresEmailVerification ? _self.requiresEmailVerification : requiresEmailVerification // ignore: cast_nullable_to_non_nullable
as bool,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
