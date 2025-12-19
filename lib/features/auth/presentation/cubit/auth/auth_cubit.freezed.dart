// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AuthState implements DiagnosticableTreeMixin {




@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'AuthState'))
    ;
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'AuthState()';
}


}

/// @nodoc
class $AuthStateCopyWith<$Res>  {
$AuthStateCopyWith(AuthState _, $Res Function(AuthState) __);
}


/// Adds pattern-matching-related methods to [AuthState].
extension AuthStatePatterns on AuthState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Initial value)?  initial,TResult Function( _AuthLoading value)?  authLoading,TResult Function( _Authenticated value)?  authenticated,TResult Function( _EmailVerified value)?  emailVerified,TResult Function( _OtpRequired value)?  otpRequired,TResult Function( _SendingOtpEmail value)?  sendingOtpEmail,TResult Function( _OtpEmailSent value)?  otpEmailSent,TResult Function( _OtpResendCoolDown value)?  otpResendCoolDown,TResult Function( _AuthError value)?  authError,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _AuthLoading() when authLoading != null:
return authLoading(_that);case _Authenticated() when authenticated != null:
return authenticated(_that);case _EmailVerified() when emailVerified != null:
return emailVerified(_that);case _OtpRequired() when otpRequired != null:
return otpRequired(_that);case _SendingOtpEmail() when sendingOtpEmail != null:
return sendingOtpEmail(_that);case _OtpEmailSent() when otpEmailSent != null:
return otpEmailSent(_that);case _OtpResendCoolDown() when otpResendCoolDown != null:
return otpResendCoolDown(_that);case _AuthError() when authError != null:
return authError(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Initial value)  initial,required TResult Function( _AuthLoading value)  authLoading,required TResult Function( _Authenticated value)  authenticated,required TResult Function( _EmailVerified value)  emailVerified,required TResult Function( _OtpRequired value)  otpRequired,required TResult Function( _SendingOtpEmail value)  sendingOtpEmail,required TResult Function( _OtpEmailSent value)  otpEmailSent,required TResult Function( _OtpResendCoolDown value)  otpResendCoolDown,required TResult Function( _AuthError value)  authError,}){
final _that = this;
switch (_that) {
case _Initial():
return initial(_that);case _AuthLoading():
return authLoading(_that);case _Authenticated():
return authenticated(_that);case _EmailVerified():
return emailVerified(_that);case _OtpRequired():
return otpRequired(_that);case _SendingOtpEmail():
return sendingOtpEmail(_that);case _OtpEmailSent():
return otpEmailSent(_that);case _OtpResendCoolDown():
return otpResendCoolDown(_that);case _AuthError():
return authError(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Initial value)?  initial,TResult? Function( _AuthLoading value)?  authLoading,TResult? Function( _Authenticated value)?  authenticated,TResult? Function( _EmailVerified value)?  emailVerified,TResult? Function( _OtpRequired value)?  otpRequired,TResult? Function( _SendingOtpEmail value)?  sendingOtpEmail,TResult? Function( _OtpEmailSent value)?  otpEmailSent,TResult? Function( _OtpResendCoolDown value)?  otpResendCoolDown,TResult? Function( _AuthError value)?  authError,}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _AuthLoading() when authLoading != null:
return authLoading(_that);case _Authenticated() when authenticated != null:
return authenticated(_that);case _EmailVerified() when emailVerified != null:
return emailVerified(_that);case _OtpRequired() when otpRequired != null:
return otpRequired(_that);case _SendingOtpEmail() when sendingOtpEmail != null:
return sendingOtpEmail(_that);case _OtpEmailSent() when otpEmailSent != null:
return otpEmailSent(_that);case _OtpResendCoolDown() when otpResendCoolDown != null:
return otpResendCoolDown(_that);case _AuthError() when authError != null:
return authError(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  authLoading,TResult Function( User user,  AuthTokens tokens)?  authenticated,TResult Function( User user,  AuthTokens? tokens)?  emailVerified,TResult Function( OtpVerificationType verificationType,  int userId,  String email)?  otpRequired,TResult Function()?  sendingOtpEmail,TResult Function( OtpVerificationType verificationType,  int userId,  String email,  int coolDownSeconds)?  otpEmailSent,TResult Function( int remainingSeconds)?  otpResendCoolDown,TResult Function( String message)?  authError,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _AuthLoading() when authLoading != null:
return authLoading();case _Authenticated() when authenticated != null:
return authenticated(_that.user,_that.tokens);case _EmailVerified() when emailVerified != null:
return emailVerified(_that.user,_that.tokens);case _OtpRequired() when otpRequired != null:
return otpRequired(_that.verificationType,_that.userId,_that.email);case _SendingOtpEmail() when sendingOtpEmail != null:
return sendingOtpEmail();case _OtpEmailSent() when otpEmailSent != null:
return otpEmailSent(_that.verificationType,_that.userId,_that.email,_that.coolDownSeconds);case _OtpResendCoolDown() when otpResendCoolDown != null:
return otpResendCoolDown(_that.remainingSeconds);case _AuthError() when authError != null:
return authError(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  authLoading,required TResult Function( User user,  AuthTokens tokens)  authenticated,required TResult Function( User user,  AuthTokens? tokens)  emailVerified,required TResult Function( OtpVerificationType verificationType,  int userId,  String email)  otpRequired,required TResult Function()  sendingOtpEmail,required TResult Function( OtpVerificationType verificationType,  int userId,  String email,  int coolDownSeconds)  otpEmailSent,required TResult Function( int remainingSeconds)  otpResendCoolDown,required TResult Function( String message)  authError,}) {final _that = this;
switch (_that) {
case _Initial():
return initial();case _AuthLoading():
return authLoading();case _Authenticated():
return authenticated(_that.user,_that.tokens);case _EmailVerified():
return emailVerified(_that.user,_that.tokens);case _OtpRequired():
return otpRequired(_that.verificationType,_that.userId,_that.email);case _SendingOtpEmail():
return sendingOtpEmail();case _OtpEmailSent():
return otpEmailSent(_that.verificationType,_that.userId,_that.email,_that.coolDownSeconds);case _OtpResendCoolDown():
return otpResendCoolDown(_that.remainingSeconds);case _AuthError():
return authError(_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  authLoading,TResult? Function( User user,  AuthTokens tokens)?  authenticated,TResult? Function( User user,  AuthTokens? tokens)?  emailVerified,TResult? Function( OtpVerificationType verificationType,  int userId,  String email)?  otpRequired,TResult? Function()?  sendingOtpEmail,TResult? Function( OtpVerificationType verificationType,  int userId,  String email,  int coolDownSeconds)?  otpEmailSent,TResult? Function( int remainingSeconds)?  otpResendCoolDown,TResult? Function( String message)?  authError,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _AuthLoading() when authLoading != null:
return authLoading();case _Authenticated() when authenticated != null:
return authenticated(_that.user,_that.tokens);case _EmailVerified() when emailVerified != null:
return emailVerified(_that.user,_that.tokens);case _OtpRequired() when otpRequired != null:
return otpRequired(_that.verificationType,_that.userId,_that.email);case _SendingOtpEmail() when sendingOtpEmail != null:
return sendingOtpEmail();case _OtpEmailSent() when otpEmailSent != null:
return otpEmailSent(_that.verificationType,_that.userId,_that.email,_that.coolDownSeconds);case _OtpResendCoolDown() when otpResendCoolDown != null:
return otpResendCoolDown(_that.remainingSeconds);case _AuthError() when authError != null:
return authError(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _Initial with DiagnosticableTreeMixin implements AuthState {
  const _Initial();
  





@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'AuthState.initial'))
    ;
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'AuthState.initial()';
}


}




/// @nodoc


class _AuthLoading with DiagnosticableTreeMixin implements AuthState {
  const _AuthLoading();
  





@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'AuthState.authLoading'))
    ;
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuthLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'AuthState.authLoading()';
}


}




/// @nodoc


class _Authenticated with DiagnosticableTreeMixin implements AuthState {
  const _Authenticated({required this.user, required this.tokens});
  

 final  User user;
 final  AuthTokens tokens;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuthenticatedCopyWith<_Authenticated> get copyWith => __$AuthenticatedCopyWithImpl<_Authenticated>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'AuthState.authenticated'))
    ..add(DiagnosticsProperty('user', user))..add(DiagnosticsProperty('tokens', tokens));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Authenticated&&(identical(other.user, user) || other.user == user)&&(identical(other.tokens, tokens) || other.tokens == tokens));
}


@override
int get hashCode => Object.hash(runtimeType,user,tokens);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'AuthState.authenticated(user: $user, tokens: $tokens)';
}


}

/// @nodoc
abstract mixin class _$AuthenticatedCopyWith<$Res> implements $AuthStateCopyWith<$Res> {
  factory _$AuthenticatedCopyWith(_Authenticated value, $Res Function(_Authenticated) _then) = __$AuthenticatedCopyWithImpl;
@useResult
$Res call({
 User user, AuthTokens tokens
});




}
/// @nodoc
class __$AuthenticatedCopyWithImpl<$Res>
    implements _$AuthenticatedCopyWith<$Res> {
  __$AuthenticatedCopyWithImpl(this._self, this._then);

  final _Authenticated _self;
  final $Res Function(_Authenticated) _then;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? user = null,Object? tokens = null,}) {
  return _then(_Authenticated(
user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as User,tokens: null == tokens ? _self.tokens : tokens // ignore: cast_nullable_to_non_nullable
as AuthTokens,
  ));
}


}

/// @nodoc


class _EmailVerified with DiagnosticableTreeMixin implements AuthState {
  const _EmailVerified({required this.user, this.tokens});
  

 final  User user;
 final  AuthTokens? tokens;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EmailVerifiedCopyWith<_EmailVerified> get copyWith => __$EmailVerifiedCopyWithImpl<_EmailVerified>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'AuthState.emailVerified'))
    ..add(DiagnosticsProperty('user', user))..add(DiagnosticsProperty('tokens', tokens));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EmailVerified&&(identical(other.user, user) || other.user == user)&&(identical(other.tokens, tokens) || other.tokens == tokens));
}


@override
int get hashCode => Object.hash(runtimeType,user,tokens);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'AuthState.emailVerified(user: $user, tokens: $tokens)';
}


}

/// @nodoc
abstract mixin class _$EmailVerifiedCopyWith<$Res> implements $AuthStateCopyWith<$Res> {
  factory _$EmailVerifiedCopyWith(_EmailVerified value, $Res Function(_EmailVerified) _then) = __$EmailVerifiedCopyWithImpl;
@useResult
$Res call({
 User user, AuthTokens? tokens
});




}
/// @nodoc
class __$EmailVerifiedCopyWithImpl<$Res>
    implements _$EmailVerifiedCopyWith<$Res> {
  __$EmailVerifiedCopyWithImpl(this._self, this._then);

  final _EmailVerified _self;
  final $Res Function(_EmailVerified) _then;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? user = null,Object? tokens = freezed,}) {
  return _then(_EmailVerified(
user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as User,tokens: freezed == tokens ? _self.tokens : tokens // ignore: cast_nullable_to_non_nullable
as AuthTokens?,
  ));
}


}

/// @nodoc


class _OtpRequired with DiagnosticableTreeMixin implements AuthState {
  const _OtpRequired({required this.verificationType, required this.userId, required this.email});
  

 final  OtpVerificationType verificationType;
 final  int userId;
 final  String email;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OtpRequiredCopyWith<_OtpRequired> get copyWith => __$OtpRequiredCopyWithImpl<_OtpRequired>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'AuthState.otpRequired'))
    ..add(DiagnosticsProperty('verificationType', verificationType))..add(DiagnosticsProperty('userId', userId))..add(DiagnosticsProperty('email', email));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OtpRequired&&(identical(other.verificationType, verificationType) || other.verificationType == verificationType)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.email, email) || other.email == email));
}


@override
int get hashCode => Object.hash(runtimeType,verificationType,userId,email);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'AuthState.otpRequired(verificationType: $verificationType, userId: $userId, email: $email)';
}


}

/// @nodoc
abstract mixin class _$OtpRequiredCopyWith<$Res> implements $AuthStateCopyWith<$Res> {
  factory _$OtpRequiredCopyWith(_OtpRequired value, $Res Function(_OtpRequired) _then) = __$OtpRequiredCopyWithImpl;
@useResult
$Res call({
 OtpVerificationType verificationType, int userId, String email
});




}
/// @nodoc
class __$OtpRequiredCopyWithImpl<$Res>
    implements _$OtpRequiredCopyWith<$Res> {
  __$OtpRequiredCopyWithImpl(this._self, this._then);

  final _OtpRequired _self;
  final $Res Function(_OtpRequired) _then;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? verificationType = null,Object? userId = null,Object? email = null,}) {
  return _then(_OtpRequired(
verificationType: null == verificationType ? _self.verificationType : verificationType // ignore: cast_nullable_to_non_nullable
as OtpVerificationType,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _SendingOtpEmail with DiagnosticableTreeMixin implements AuthState {
  const _SendingOtpEmail();
  





@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'AuthState.sendingOtpEmail'))
    ;
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SendingOtpEmail);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'AuthState.sendingOtpEmail()';
}


}




/// @nodoc


class _OtpEmailSent with DiagnosticableTreeMixin implements AuthState {
  const _OtpEmailSent({required this.verificationType, required this.userId, required this.email, required this.coolDownSeconds});
  

 final  OtpVerificationType verificationType;
 final  int userId;
 final  String email;
 final  int coolDownSeconds;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OtpEmailSentCopyWith<_OtpEmailSent> get copyWith => __$OtpEmailSentCopyWithImpl<_OtpEmailSent>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'AuthState.otpEmailSent'))
    ..add(DiagnosticsProperty('verificationType', verificationType))..add(DiagnosticsProperty('userId', userId))..add(DiagnosticsProperty('email', email))..add(DiagnosticsProperty('coolDownSeconds', coolDownSeconds));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OtpEmailSent&&(identical(other.verificationType, verificationType) || other.verificationType == verificationType)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.email, email) || other.email == email)&&(identical(other.coolDownSeconds, coolDownSeconds) || other.coolDownSeconds == coolDownSeconds));
}


@override
int get hashCode => Object.hash(runtimeType,verificationType,userId,email,coolDownSeconds);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'AuthState.otpEmailSent(verificationType: $verificationType, userId: $userId, email: $email, coolDownSeconds: $coolDownSeconds)';
}


}

/// @nodoc
abstract mixin class _$OtpEmailSentCopyWith<$Res> implements $AuthStateCopyWith<$Res> {
  factory _$OtpEmailSentCopyWith(_OtpEmailSent value, $Res Function(_OtpEmailSent) _then) = __$OtpEmailSentCopyWithImpl;
@useResult
$Res call({
 OtpVerificationType verificationType, int userId, String email, int coolDownSeconds
});




}
/// @nodoc
class __$OtpEmailSentCopyWithImpl<$Res>
    implements _$OtpEmailSentCopyWith<$Res> {
  __$OtpEmailSentCopyWithImpl(this._self, this._then);

  final _OtpEmailSent _self;
  final $Res Function(_OtpEmailSent) _then;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? verificationType = null,Object? userId = null,Object? email = null,Object? coolDownSeconds = null,}) {
  return _then(_OtpEmailSent(
verificationType: null == verificationType ? _self.verificationType : verificationType // ignore: cast_nullable_to_non_nullable
as OtpVerificationType,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,coolDownSeconds: null == coolDownSeconds ? _self.coolDownSeconds : coolDownSeconds // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _OtpResendCoolDown with DiagnosticableTreeMixin implements AuthState {
  const _OtpResendCoolDown({required this.remainingSeconds});
  

 final  int remainingSeconds;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OtpResendCoolDownCopyWith<_OtpResendCoolDown> get copyWith => __$OtpResendCoolDownCopyWithImpl<_OtpResendCoolDown>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'AuthState.otpResendCoolDown'))
    ..add(DiagnosticsProperty('remainingSeconds', remainingSeconds));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OtpResendCoolDown&&(identical(other.remainingSeconds, remainingSeconds) || other.remainingSeconds == remainingSeconds));
}


@override
int get hashCode => Object.hash(runtimeType,remainingSeconds);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'AuthState.otpResendCoolDown(remainingSeconds: $remainingSeconds)';
}


}

/// @nodoc
abstract mixin class _$OtpResendCoolDownCopyWith<$Res> implements $AuthStateCopyWith<$Res> {
  factory _$OtpResendCoolDownCopyWith(_OtpResendCoolDown value, $Res Function(_OtpResendCoolDown) _then) = __$OtpResendCoolDownCopyWithImpl;
@useResult
$Res call({
 int remainingSeconds
});




}
/// @nodoc
class __$OtpResendCoolDownCopyWithImpl<$Res>
    implements _$OtpResendCoolDownCopyWith<$Res> {
  __$OtpResendCoolDownCopyWithImpl(this._self, this._then);

  final _OtpResendCoolDown _self;
  final $Res Function(_OtpResendCoolDown) _then;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? remainingSeconds = null,}) {
  return _then(_OtpResendCoolDown(
remainingSeconds: null == remainingSeconds ? _self.remainingSeconds : remainingSeconds // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _AuthError with DiagnosticableTreeMixin implements AuthState {
  const _AuthError(this.message);
  

 final  String message;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuthErrorCopyWith<_AuthError> get copyWith => __$AuthErrorCopyWithImpl<_AuthError>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'AuthState.authError'))
    ..add(DiagnosticsProperty('message', message));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuthError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'AuthState.authError(message: $message)';
}


}

/// @nodoc
abstract mixin class _$AuthErrorCopyWith<$Res> implements $AuthStateCopyWith<$Res> {
  factory _$AuthErrorCopyWith(_AuthError value, $Res Function(_AuthError) _then) = __$AuthErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$AuthErrorCopyWithImpl<$Res>
    implements _$AuthErrorCopyWith<$Res> {
  __$AuthErrorCopyWithImpl(this._self, this._then);

  final _AuthError _self;
  final $Res Function(_AuthError) _then;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_AuthError(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
