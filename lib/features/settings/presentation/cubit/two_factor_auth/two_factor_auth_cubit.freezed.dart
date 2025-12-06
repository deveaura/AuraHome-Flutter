// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'two_factor_auth_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TwoFactorAuthState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TwoFactorAuthState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TwoFactorAuthState()';
}


}

/// @nodoc
class $TwoFactorAuthStateCopyWith<$Res>  {
$TwoFactorAuthStateCopyWith(TwoFactorAuthState _, $Res Function(TwoFactorAuthState) __);
}


/// Adds pattern-matching-related methods to [TwoFactorAuthState].
extension TwoFactorAuthStatePatterns on TwoFactorAuthState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Initial value)?  initial,TResult Function( _DisablePasswordEntry value)?  disablePasswordEntry,TResult Function( _Disabling value)?  disabling,TResult Function( _DisableSuccess value)?  disableSuccess,TResult Function( _MethodSelection value)?  methodSelection,TResult Function( _PasswordVerification value)?  passwordVerification,TResult Function( _VerifyingPassword value)?  verifyingPassword,TResult Function( _EmailSetup value)?  emailSetup,TResult Function( _EnablingEmail2FA value)?  enablingEmail2FA,TResult Function( _EmailSetupSuccess value)?  emailSetupSuccess,TResult Function( _AuthenticatorSetup value)?  authenticatorSetup,TResult Function( _ConfirmingAuthenticator value)?  confirmingAuthenticator,TResult Function( _AuthenticatorCodeEntry value)?  authenticatorCodeEntry,TResult Function( _VerifyingAuthenticatorCode value)?  verifyingAuthenticatorCode,TResult Function( _AuthenticatorSetupSuccess value)?  authenticatorSetupSuccess,TResult Function( _BackupCodesView value)?  backupCodesView,TResult Function( _Error value)?  error,TResult Function( _DisableError value)?  disableError,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _DisablePasswordEntry() when disablePasswordEntry != null:
return disablePasswordEntry(_that);case _Disabling() when disabling != null:
return disabling(_that);case _DisableSuccess() when disableSuccess != null:
return disableSuccess(_that);case _MethodSelection() when methodSelection != null:
return methodSelection(_that);case _PasswordVerification() when passwordVerification != null:
return passwordVerification(_that);case _VerifyingPassword() when verifyingPassword != null:
return verifyingPassword(_that);case _EmailSetup() when emailSetup != null:
return emailSetup(_that);case _EnablingEmail2FA() when enablingEmail2FA != null:
return enablingEmail2FA(_that);case _EmailSetupSuccess() when emailSetupSuccess != null:
return emailSetupSuccess(_that);case _AuthenticatorSetup() when authenticatorSetup != null:
return authenticatorSetup(_that);case _ConfirmingAuthenticator() when confirmingAuthenticator != null:
return confirmingAuthenticator(_that);case _AuthenticatorCodeEntry() when authenticatorCodeEntry != null:
return authenticatorCodeEntry(_that);case _VerifyingAuthenticatorCode() when verifyingAuthenticatorCode != null:
return verifyingAuthenticatorCode(_that);case _AuthenticatorSetupSuccess() when authenticatorSetupSuccess != null:
return authenticatorSetupSuccess(_that);case _BackupCodesView() when backupCodesView != null:
return backupCodesView(_that);case _Error() when error != null:
return error(_that);case _DisableError() when disableError != null:
return disableError(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Initial value)  initial,required TResult Function( _DisablePasswordEntry value)  disablePasswordEntry,required TResult Function( _Disabling value)  disabling,required TResult Function( _DisableSuccess value)  disableSuccess,required TResult Function( _MethodSelection value)  methodSelection,required TResult Function( _PasswordVerification value)  passwordVerification,required TResult Function( _VerifyingPassword value)  verifyingPassword,required TResult Function( _EmailSetup value)  emailSetup,required TResult Function( _EnablingEmail2FA value)  enablingEmail2FA,required TResult Function( _EmailSetupSuccess value)  emailSetupSuccess,required TResult Function( _AuthenticatorSetup value)  authenticatorSetup,required TResult Function( _ConfirmingAuthenticator value)  confirmingAuthenticator,required TResult Function( _AuthenticatorCodeEntry value)  authenticatorCodeEntry,required TResult Function( _VerifyingAuthenticatorCode value)  verifyingAuthenticatorCode,required TResult Function( _AuthenticatorSetupSuccess value)  authenticatorSetupSuccess,required TResult Function( _BackupCodesView value)  backupCodesView,required TResult Function( _Error value)  error,required TResult Function( _DisableError value)  disableError,}){
final _that = this;
switch (_that) {
case _Initial():
return initial(_that);case _DisablePasswordEntry():
return disablePasswordEntry(_that);case _Disabling():
return disabling(_that);case _DisableSuccess():
return disableSuccess(_that);case _MethodSelection():
return methodSelection(_that);case _PasswordVerification():
return passwordVerification(_that);case _VerifyingPassword():
return verifyingPassword(_that);case _EmailSetup():
return emailSetup(_that);case _EnablingEmail2FA():
return enablingEmail2FA(_that);case _EmailSetupSuccess():
return emailSetupSuccess(_that);case _AuthenticatorSetup():
return authenticatorSetup(_that);case _ConfirmingAuthenticator():
return confirmingAuthenticator(_that);case _AuthenticatorCodeEntry():
return authenticatorCodeEntry(_that);case _VerifyingAuthenticatorCode():
return verifyingAuthenticatorCode(_that);case _AuthenticatorSetupSuccess():
return authenticatorSetupSuccess(_that);case _BackupCodesView():
return backupCodesView(_that);case _Error():
return error(_that);case _DisableError():
return disableError(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Initial value)?  initial,TResult? Function( _DisablePasswordEntry value)?  disablePasswordEntry,TResult? Function( _Disabling value)?  disabling,TResult? Function( _DisableSuccess value)?  disableSuccess,TResult? Function( _MethodSelection value)?  methodSelection,TResult? Function( _PasswordVerification value)?  passwordVerification,TResult? Function( _VerifyingPassword value)?  verifyingPassword,TResult? Function( _EmailSetup value)?  emailSetup,TResult? Function( _EnablingEmail2FA value)?  enablingEmail2FA,TResult? Function( _EmailSetupSuccess value)?  emailSetupSuccess,TResult? Function( _AuthenticatorSetup value)?  authenticatorSetup,TResult? Function( _ConfirmingAuthenticator value)?  confirmingAuthenticator,TResult? Function( _AuthenticatorCodeEntry value)?  authenticatorCodeEntry,TResult? Function( _VerifyingAuthenticatorCode value)?  verifyingAuthenticatorCode,TResult? Function( _AuthenticatorSetupSuccess value)?  authenticatorSetupSuccess,TResult? Function( _BackupCodesView value)?  backupCodesView,TResult? Function( _Error value)?  error,TResult? Function( _DisableError value)?  disableError,}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _DisablePasswordEntry() when disablePasswordEntry != null:
return disablePasswordEntry(_that);case _Disabling() when disabling != null:
return disabling(_that);case _DisableSuccess() when disableSuccess != null:
return disableSuccess(_that);case _MethodSelection() when methodSelection != null:
return methodSelection(_that);case _PasswordVerification() when passwordVerification != null:
return passwordVerification(_that);case _VerifyingPassword() when verifyingPassword != null:
return verifyingPassword(_that);case _EmailSetup() when emailSetup != null:
return emailSetup(_that);case _EnablingEmail2FA() when enablingEmail2FA != null:
return enablingEmail2FA(_that);case _EmailSetupSuccess() when emailSetupSuccess != null:
return emailSetupSuccess(_that);case _AuthenticatorSetup() when authenticatorSetup != null:
return authenticatorSetup(_that);case _ConfirmingAuthenticator() when confirmingAuthenticator != null:
return confirmingAuthenticator(_that);case _AuthenticatorCodeEntry() when authenticatorCodeEntry != null:
return authenticatorCodeEntry(_that);case _VerifyingAuthenticatorCode() when verifyingAuthenticatorCode != null:
return verifyingAuthenticatorCode(_that);case _AuthenticatorSetupSuccess() when authenticatorSetupSuccess != null:
return authenticatorSetupSuccess(_that);case _BackupCodesView() when backupCodesView != null:
return backupCodesView(_that);case _Error() when error != null:
return error(_that);case _DisableError() when disableError != null:
return disableError(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( bool is2FAEnabled,  String? currentMethod,  String? userEmail)?  initial,TResult Function( String currentMethod)?  disablePasswordEntry,TResult Function( String currentMethod)?  disabling,TResult Function()?  disableSuccess,TResult Function()?  methodSelection,TResult Function( TwoFactorMethod selectedMethod)?  passwordVerification,TResult Function( TwoFactorMethod selectedMethod)?  verifyingPassword,TResult Function( String email)?  emailSetup,TResult Function( String email)?  enablingEmail2FA,TResult Function( String email,  String message)?  emailSetupSuccess,TResult Function( String secretKey,  String qrCodeData,  List<String> recoveryCodes)?  authenticatorSetup,TResult Function( String secretKey)?  confirmingAuthenticator,TResult Function( String secretKey,  List<String> recoveryCodes)?  authenticatorCodeEntry,TResult Function( String secretKey,  List<String> recoveryCodes)?  verifyingAuthenticatorCode,TResult Function( List<String> recoveryCodes,  String message)?  authenticatorSetupSuccess,TResult Function( List<String> recoveryCodes)?  backupCodesView,TResult Function( TwoFactorMethod selectedMethod,  String message)?  error,TResult Function( String currentMethod,  String message)?  disableError,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.is2FAEnabled,_that.currentMethod,_that.userEmail);case _DisablePasswordEntry() when disablePasswordEntry != null:
return disablePasswordEntry(_that.currentMethod);case _Disabling() when disabling != null:
return disabling(_that.currentMethod);case _DisableSuccess() when disableSuccess != null:
return disableSuccess();case _MethodSelection() when methodSelection != null:
return methodSelection();case _PasswordVerification() when passwordVerification != null:
return passwordVerification(_that.selectedMethod);case _VerifyingPassword() when verifyingPassword != null:
return verifyingPassword(_that.selectedMethod);case _EmailSetup() when emailSetup != null:
return emailSetup(_that.email);case _EnablingEmail2FA() when enablingEmail2FA != null:
return enablingEmail2FA(_that.email);case _EmailSetupSuccess() when emailSetupSuccess != null:
return emailSetupSuccess(_that.email,_that.message);case _AuthenticatorSetup() when authenticatorSetup != null:
return authenticatorSetup(_that.secretKey,_that.qrCodeData,_that.recoveryCodes);case _ConfirmingAuthenticator() when confirmingAuthenticator != null:
return confirmingAuthenticator(_that.secretKey);case _AuthenticatorCodeEntry() when authenticatorCodeEntry != null:
return authenticatorCodeEntry(_that.secretKey,_that.recoveryCodes);case _VerifyingAuthenticatorCode() when verifyingAuthenticatorCode != null:
return verifyingAuthenticatorCode(_that.secretKey,_that.recoveryCodes);case _AuthenticatorSetupSuccess() when authenticatorSetupSuccess != null:
return authenticatorSetupSuccess(_that.recoveryCodes,_that.message);case _BackupCodesView() when backupCodesView != null:
return backupCodesView(_that.recoveryCodes);case _Error() when error != null:
return error(_that.selectedMethod,_that.message);case _DisableError() when disableError != null:
return disableError(_that.currentMethod,_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( bool is2FAEnabled,  String? currentMethod,  String? userEmail)  initial,required TResult Function( String currentMethod)  disablePasswordEntry,required TResult Function( String currentMethod)  disabling,required TResult Function()  disableSuccess,required TResult Function()  methodSelection,required TResult Function( TwoFactorMethod selectedMethod)  passwordVerification,required TResult Function( TwoFactorMethod selectedMethod)  verifyingPassword,required TResult Function( String email)  emailSetup,required TResult Function( String email)  enablingEmail2FA,required TResult Function( String email,  String message)  emailSetupSuccess,required TResult Function( String secretKey,  String qrCodeData,  List<String> recoveryCodes)  authenticatorSetup,required TResult Function( String secretKey)  confirmingAuthenticator,required TResult Function( String secretKey,  List<String> recoveryCodes)  authenticatorCodeEntry,required TResult Function( String secretKey,  List<String> recoveryCodes)  verifyingAuthenticatorCode,required TResult Function( List<String> recoveryCodes,  String message)  authenticatorSetupSuccess,required TResult Function( List<String> recoveryCodes)  backupCodesView,required TResult Function( TwoFactorMethod selectedMethod,  String message)  error,required TResult Function( String currentMethod,  String message)  disableError,}) {final _that = this;
switch (_that) {
case _Initial():
return initial(_that.is2FAEnabled,_that.currentMethod,_that.userEmail);case _DisablePasswordEntry():
return disablePasswordEntry(_that.currentMethod);case _Disabling():
return disabling(_that.currentMethod);case _DisableSuccess():
return disableSuccess();case _MethodSelection():
return methodSelection();case _PasswordVerification():
return passwordVerification(_that.selectedMethod);case _VerifyingPassword():
return verifyingPassword(_that.selectedMethod);case _EmailSetup():
return emailSetup(_that.email);case _EnablingEmail2FA():
return enablingEmail2FA(_that.email);case _EmailSetupSuccess():
return emailSetupSuccess(_that.email,_that.message);case _AuthenticatorSetup():
return authenticatorSetup(_that.secretKey,_that.qrCodeData,_that.recoveryCodes);case _ConfirmingAuthenticator():
return confirmingAuthenticator(_that.secretKey);case _AuthenticatorCodeEntry():
return authenticatorCodeEntry(_that.secretKey,_that.recoveryCodes);case _VerifyingAuthenticatorCode():
return verifyingAuthenticatorCode(_that.secretKey,_that.recoveryCodes);case _AuthenticatorSetupSuccess():
return authenticatorSetupSuccess(_that.recoveryCodes,_that.message);case _BackupCodesView():
return backupCodesView(_that.recoveryCodes);case _Error():
return error(_that.selectedMethod,_that.message);case _DisableError():
return disableError(_that.currentMethod,_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( bool is2FAEnabled,  String? currentMethod,  String? userEmail)?  initial,TResult? Function( String currentMethod)?  disablePasswordEntry,TResult? Function( String currentMethod)?  disabling,TResult? Function()?  disableSuccess,TResult? Function()?  methodSelection,TResult? Function( TwoFactorMethod selectedMethod)?  passwordVerification,TResult? Function( TwoFactorMethod selectedMethod)?  verifyingPassword,TResult? Function( String email)?  emailSetup,TResult? Function( String email)?  enablingEmail2FA,TResult? Function( String email,  String message)?  emailSetupSuccess,TResult? Function( String secretKey,  String qrCodeData,  List<String> recoveryCodes)?  authenticatorSetup,TResult? Function( String secretKey)?  confirmingAuthenticator,TResult? Function( String secretKey,  List<String> recoveryCodes)?  authenticatorCodeEntry,TResult? Function( String secretKey,  List<String> recoveryCodes)?  verifyingAuthenticatorCode,TResult? Function( List<String> recoveryCodes,  String message)?  authenticatorSetupSuccess,TResult? Function( List<String> recoveryCodes)?  backupCodesView,TResult? Function( TwoFactorMethod selectedMethod,  String message)?  error,TResult? Function( String currentMethod,  String message)?  disableError,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.is2FAEnabled,_that.currentMethod,_that.userEmail);case _DisablePasswordEntry() when disablePasswordEntry != null:
return disablePasswordEntry(_that.currentMethod);case _Disabling() when disabling != null:
return disabling(_that.currentMethod);case _DisableSuccess() when disableSuccess != null:
return disableSuccess();case _MethodSelection() when methodSelection != null:
return methodSelection();case _PasswordVerification() when passwordVerification != null:
return passwordVerification(_that.selectedMethod);case _VerifyingPassword() when verifyingPassword != null:
return verifyingPassword(_that.selectedMethod);case _EmailSetup() when emailSetup != null:
return emailSetup(_that.email);case _EnablingEmail2FA() when enablingEmail2FA != null:
return enablingEmail2FA(_that.email);case _EmailSetupSuccess() when emailSetupSuccess != null:
return emailSetupSuccess(_that.email,_that.message);case _AuthenticatorSetup() when authenticatorSetup != null:
return authenticatorSetup(_that.secretKey,_that.qrCodeData,_that.recoveryCodes);case _ConfirmingAuthenticator() when confirmingAuthenticator != null:
return confirmingAuthenticator(_that.secretKey);case _AuthenticatorCodeEntry() when authenticatorCodeEntry != null:
return authenticatorCodeEntry(_that.secretKey,_that.recoveryCodes);case _VerifyingAuthenticatorCode() when verifyingAuthenticatorCode != null:
return verifyingAuthenticatorCode(_that.secretKey,_that.recoveryCodes);case _AuthenticatorSetupSuccess() when authenticatorSetupSuccess != null:
return authenticatorSetupSuccess(_that.recoveryCodes,_that.message);case _BackupCodesView() when backupCodesView != null:
return backupCodesView(_that.recoveryCodes);case _Error() when error != null:
return error(_that.selectedMethod,_that.message);case _DisableError() when disableError != null:
return disableError(_that.currentMethod,_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements TwoFactorAuthState {
  const _Initial({required this.is2FAEnabled, this.currentMethod, this.userEmail});
  

 final  bool is2FAEnabled;
 final  String? currentMethod;
 final  String? userEmail;

/// Create a copy of TwoFactorAuthState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InitialCopyWith<_Initial> get copyWith => __$InitialCopyWithImpl<_Initial>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial&&(identical(other.is2FAEnabled, is2FAEnabled) || other.is2FAEnabled == is2FAEnabled)&&(identical(other.currentMethod, currentMethod) || other.currentMethod == currentMethod)&&(identical(other.userEmail, userEmail) || other.userEmail == userEmail));
}


@override
int get hashCode => Object.hash(runtimeType,is2FAEnabled,currentMethod,userEmail);

@override
String toString() {
  return 'TwoFactorAuthState.initial(is2FAEnabled: $is2FAEnabled, currentMethod: $currentMethod, userEmail: $userEmail)';
}


}

/// @nodoc
abstract mixin class _$InitialCopyWith<$Res> implements $TwoFactorAuthStateCopyWith<$Res> {
  factory _$InitialCopyWith(_Initial value, $Res Function(_Initial) _then) = __$InitialCopyWithImpl;
@useResult
$Res call({
 bool is2FAEnabled, String? currentMethod, String? userEmail
});




}
/// @nodoc
class __$InitialCopyWithImpl<$Res>
    implements _$InitialCopyWith<$Res> {
  __$InitialCopyWithImpl(this._self, this._then);

  final _Initial _self;
  final $Res Function(_Initial) _then;

/// Create a copy of TwoFactorAuthState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? is2FAEnabled = null,Object? currentMethod = freezed,Object? userEmail = freezed,}) {
  return _then(_Initial(
is2FAEnabled: null == is2FAEnabled ? _self.is2FAEnabled : is2FAEnabled // ignore: cast_nullable_to_non_nullable
as bool,currentMethod: freezed == currentMethod ? _self.currentMethod : currentMethod // ignore: cast_nullable_to_non_nullable
as String?,userEmail: freezed == userEmail ? _self.userEmail : userEmail // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class _DisablePasswordEntry implements TwoFactorAuthState {
  const _DisablePasswordEntry({required this.currentMethod});
  

 final  String currentMethod;

/// Create a copy of TwoFactorAuthState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DisablePasswordEntryCopyWith<_DisablePasswordEntry> get copyWith => __$DisablePasswordEntryCopyWithImpl<_DisablePasswordEntry>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DisablePasswordEntry&&(identical(other.currentMethod, currentMethod) || other.currentMethod == currentMethod));
}


@override
int get hashCode => Object.hash(runtimeType,currentMethod);

@override
String toString() {
  return 'TwoFactorAuthState.disablePasswordEntry(currentMethod: $currentMethod)';
}


}

/// @nodoc
abstract mixin class _$DisablePasswordEntryCopyWith<$Res> implements $TwoFactorAuthStateCopyWith<$Res> {
  factory _$DisablePasswordEntryCopyWith(_DisablePasswordEntry value, $Res Function(_DisablePasswordEntry) _then) = __$DisablePasswordEntryCopyWithImpl;
@useResult
$Res call({
 String currentMethod
});




}
/// @nodoc
class __$DisablePasswordEntryCopyWithImpl<$Res>
    implements _$DisablePasswordEntryCopyWith<$Res> {
  __$DisablePasswordEntryCopyWithImpl(this._self, this._then);

  final _DisablePasswordEntry _self;
  final $Res Function(_DisablePasswordEntry) _then;

/// Create a copy of TwoFactorAuthState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? currentMethod = null,}) {
  return _then(_DisablePasswordEntry(
currentMethod: null == currentMethod ? _self.currentMethod : currentMethod // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _Disabling implements TwoFactorAuthState {
  const _Disabling({required this.currentMethod});
  

 final  String currentMethod;

/// Create a copy of TwoFactorAuthState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DisablingCopyWith<_Disabling> get copyWith => __$DisablingCopyWithImpl<_Disabling>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Disabling&&(identical(other.currentMethod, currentMethod) || other.currentMethod == currentMethod));
}


@override
int get hashCode => Object.hash(runtimeType,currentMethod);

@override
String toString() {
  return 'TwoFactorAuthState.disabling(currentMethod: $currentMethod)';
}


}

/// @nodoc
abstract mixin class _$DisablingCopyWith<$Res> implements $TwoFactorAuthStateCopyWith<$Res> {
  factory _$DisablingCopyWith(_Disabling value, $Res Function(_Disabling) _then) = __$DisablingCopyWithImpl;
@useResult
$Res call({
 String currentMethod
});




}
/// @nodoc
class __$DisablingCopyWithImpl<$Res>
    implements _$DisablingCopyWith<$Res> {
  __$DisablingCopyWithImpl(this._self, this._then);

  final _Disabling _self;
  final $Res Function(_Disabling) _then;

/// Create a copy of TwoFactorAuthState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? currentMethod = null,}) {
  return _then(_Disabling(
currentMethod: null == currentMethod ? _self.currentMethod : currentMethod // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _DisableSuccess implements TwoFactorAuthState {
  const _DisableSuccess();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DisableSuccess);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TwoFactorAuthState.disableSuccess()';
}


}




/// @nodoc


class _MethodSelection implements TwoFactorAuthState {
  const _MethodSelection();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MethodSelection);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TwoFactorAuthState.methodSelection()';
}


}




/// @nodoc


class _PasswordVerification implements TwoFactorAuthState {
  const _PasswordVerification({required this.selectedMethod});
  

 final  TwoFactorMethod selectedMethod;

/// Create a copy of TwoFactorAuthState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PasswordVerificationCopyWith<_PasswordVerification> get copyWith => __$PasswordVerificationCopyWithImpl<_PasswordVerification>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PasswordVerification&&(identical(other.selectedMethod, selectedMethod) || other.selectedMethod == selectedMethod));
}


@override
int get hashCode => Object.hash(runtimeType,selectedMethod);

@override
String toString() {
  return 'TwoFactorAuthState.passwordVerification(selectedMethod: $selectedMethod)';
}


}

/// @nodoc
abstract mixin class _$PasswordVerificationCopyWith<$Res> implements $TwoFactorAuthStateCopyWith<$Res> {
  factory _$PasswordVerificationCopyWith(_PasswordVerification value, $Res Function(_PasswordVerification) _then) = __$PasswordVerificationCopyWithImpl;
@useResult
$Res call({
 TwoFactorMethod selectedMethod
});




}
/// @nodoc
class __$PasswordVerificationCopyWithImpl<$Res>
    implements _$PasswordVerificationCopyWith<$Res> {
  __$PasswordVerificationCopyWithImpl(this._self, this._then);

  final _PasswordVerification _self;
  final $Res Function(_PasswordVerification) _then;

/// Create a copy of TwoFactorAuthState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? selectedMethod = null,}) {
  return _then(_PasswordVerification(
selectedMethod: null == selectedMethod ? _self.selectedMethod : selectedMethod // ignore: cast_nullable_to_non_nullable
as TwoFactorMethod,
  ));
}


}

/// @nodoc


class _VerifyingPassword implements TwoFactorAuthState {
  const _VerifyingPassword({required this.selectedMethod});
  

 final  TwoFactorMethod selectedMethod;

/// Create a copy of TwoFactorAuthState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VerifyingPasswordCopyWith<_VerifyingPassword> get copyWith => __$VerifyingPasswordCopyWithImpl<_VerifyingPassword>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _VerifyingPassword&&(identical(other.selectedMethod, selectedMethod) || other.selectedMethod == selectedMethod));
}


@override
int get hashCode => Object.hash(runtimeType,selectedMethod);

@override
String toString() {
  return 'TwoFactorAuthState.verifyingPassword(selectedMethod: $selectedMethod)';
}


}

/// @nodoc
abstract mixin class _$VerifyingPasswordCopyWith<$Res> implements $TwoFactorAuthStateCopyWith<$Res> {
  factory _$VerifyingPasswordCopyWith(_VerifyingPassword value, $Res Function(_VerifyingPassword) _then) = __$VerifyingPasswordCopyWithImpl;
@useResult
$Res call({
 TwoFactorMethod selectedMethod
});




}
/// @nodoc
class __$VerifyingPasswordCopyWithImpl<$Res>
    implements _$VerifyingPasswordCopyWith<$Res> {
  __$VerifyingPasswordCopyWithImpl(this._self, this._then);

  final _VerifyingPassword _self;
  final $Res Function(_VerifyingPassword) _then;

/// Create a copy of TwoFactorAuthState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? selectedMethod = null,}) {
  return _then(_VerifyingPassword(
selectedMethod: null == selectedMethod ? _self.selectedMethod : selectedMethod // ignore: cast_nullable_to_non_nullable
as TwoFactorMethod,
  ));
}


}

/// @nodoc


class _EmailSetup implements TwoFactorAuthState {
  const _EmailSetup({required this.email});
  

 final  String email;

/// Create a copy of TwoFactorAuthState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EmailSetupCopyWith<_EmailSetup> get copyWith => __$EmailSetupCopyWithImpl<_EmailSetup>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EmailSetup&&(identical(other.email, email) || other.email == email));
}


@override
int get hashCode => Object.hash(runtimeType,email);

@override
String toString() {
  return 'TwoFactorAuthState.emailSetup(email: $email)';
}


}

/// @nodoc
abstract mixin class _$EmailSetupCopyWith<$Res> implements $TwoFactorAuthStateCopyWith<$Res> {
  factory _$EmailSetupCopyWith(_EmailSetup value, $Res Function(_EmailSetup) _then) = __$EmailSetupCopyWithImpl;
@useResult
$Res call({
 String email
});




}
/// @nodoc
class __$EmailSetupCopyWithImpl<$Res>
    implements _$EmailSetupCopyWith<$Res> {
  __$EmailSetupCopyWithImpl(this._self, this._then);

  final _EmailSetup _self;
  final $Res Function(_EmailSetup) _then;

/// Create a copy of TwoFactorAuthState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? email = null,}) {
  return _then(_EmailSetup(
email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _EnablingEmail2FA implements TwoFactorAuthState {
  const _EnablingEmail2FA({required this.email});
  

 final  String email;

/// Create a copy of TwoFactorAuthState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EnablingEmail2FACopyWith<_EnablingEmail2FA> get copyWith => __$EnablingEmail2FACopyWithImpl<_EnablingEmail2FA>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EnablingEmail2FA&&(identical(other.email, email) || other.email == email));
}


@override
int get hashCode => Object.hash(runtimeType,email);

@override
String toString() {
  return 'TwoFactorAuthState.enablingEmail2FA(email: $email)';
}


}

/// @nodoc
abstract mixin class _$EnablingEmail2FACopyWith<$Res> implements $TwoFactorAuthStateCopyWith<$Res> {
  factory _$EnablingEmail2FACopyWith(_EnablingEmail2FA value, $Res Function(_EnablingEmail2FA) _then) = __$EnablingEmail2FACopyWithImpl;
@useResult
$Res call({
 String email
});




}
/// @nodoc
class __$EnablingEmail2FACopyWithImpl<$Res>
    implements _$EnablingEmail2FACopyWith<$Res> {
  __$EnablingEmail2FACopyWithImpl(this._self, this._then);

  final _EnablingEmail2FA _self;
  final $Res Function(_EnablingEmail2FA) _then;

/// Create a copy of TwoFactorAuthState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? email = null,}) {
  return _then(_EnablingEmail2FA(
email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _EmailSetupSuccess implements TwoFactorAuthState {
  const _EmailSetupSuccess({required this.email, required this.message});
  

 final  String email;
 final  String message;

/// Create a copy of TwoFactorAuthState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EmailSetupSuccessCopyWith<_EmailSetupSuccess> get copyWith => __$EmailSetupSuccessCopyWithImpl<_EmailSetupSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EmailSetupSuccess&&(identical(other.email, email) || other.email == email)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,email,message);

@override
String toString() {
  return 'TwoFactorAuthState.emailSetupSuccess(email: $email, message: $message)';
}


}

/// @nodoc
abstract mixin class _$EmailSetupSuccessCopyWith<$Res> implements $TwoFactorAuthStateCopyWith<$Res> {
  factory _$EmailSetupSuccessCopyWith(_EmailSetupSuccess value, $Res Function(_EmailSetupSuccess) _then) = __$EmailSetupSuccessCopyWithImpl;
@useResult
$Res call({
 String email, String message
});




}
/// @nodoc
class __$EmailSetupSuccessCopyWithImpl<$Res>
    implements _$EmailSetupSuccessCopyWith<$Res> {
  __$EmailSetupSuccessCopyWithImpl(this._self, this._then);

  final _EmailSetupSuccess _self;
  final $Res Function(_EmailSetupSuccess) _then;

/// Create a copy of TwoFactorAuthState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? email = null,Object? message = null,}) {
  return _then(_EmailSetupSuccess(
email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _AuthenticatorSetup implements TwoFactorAuthState {
  const _AuthenticatorSetup({required this.secretKey, required this.qrCodeData, required final  List<String> recoveryCodes}): _recoveryCodes = recoveryCodes;
  

 final  String secretKey;
 final  String qrCodeData;
 final  List<String> _recoveryCodes;
 List<String> get recoveryCodes {
  if (_recoveryCodes is EqualUnmodifiableListView) return _recoveryCodes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_recoveryCodes);
}


/// Create a copy of TwoFactorAuthState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuthenticatorSetupCopyWith<_AuthenticatorSetup> get copyWith => __$AuthenticatorSetupCopyWithImpl<_AuthenticatorSetup>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuthenticatorSetup&&(identical(other.secretKey, secretKey) || other.secretKey == secretKey)&&(identical(other.qrCodeData, qrCodeData) || other.qrCodeData == qrCodeData)&&const DeepCollectionEquality().equals(other._recoveryCodes, _recoveryCodes));
}


@override
int get hashCode => Object.hash(runtimeType,secretKey,qrCodeData,const DeepCollectionEquality().hash(_recoveryCodes));

@override
String toString() {
  return 'TwoFactorAuthState.authenticatorSetup(secretKey: $secretKey, qrCodeData: $qrCodeData, recoveryCodes: $recoveryCodes)';
}


}

/// @nodoc
abstract mixin class _$AuthenticatorSetupCopyWith<$Res> implements $TwoFactorAuthStateCopyWith<$Res> {
  factory _$AuthenticatorSetupCopyWith(_AuthenticatorSetup value, $Res Function(_AuthenticatorSetup) _then) = __$AuthenticatorSetupCopyWithImpl;
@useResult
$Res call({
 String secretKey, String qrCodeData, List<String> recoveryCodes
});




}
/// @nodoc
class __$AuthenticatorSetupCopyWithImpl<$Res>
    implements _$AuthenticatorSetupCopyWith<$Res> {
  __$AuthenticatorSetupCopyWithImpl(this._self, this._then);

  final _AuthenticatorSetup _self;
  final $Res Function(_AuthenticatorSetup) _then;

/// Create a copy of TwoFactorAuthState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? secretKey = null,Object? qrCodeData = null,Object? recoveryCodes = null,}) {
  return _then(_AuthenticatorSetup(
secretKey: null == secretKey ? _self.secretKey : secretKey // ignore: cast_nullable_to_non_nullable
as String,qrCodeData: null == qrCodeData ? _self.qrCodeData : qrCodeData // ignore: cast_nullable_to_non_nullable
as String,recoveryCodes: null == recoveryCodes ? _self._recoveryCodes : recoveryCodes // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

/// @nodoc


class _ConfirmingAuthenticator implements TwoFactorAuthState {
  const _ConfirmingAuthenticator({required this.secretKey});
  

 final  String secretKey;

/// Create a copy of TwoFactorAuthState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConfirmingAuthenticatorCopyWith<_ConfirmingAuthenticator> get copyWith => __$ConfirmingAuthenticatorCopyWithImpl<_ConfirmingAuthenticator>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ConfirmingAuthenticator&&(identical(other.secretKey, secretKey) || other.secretKey == secretKey));
}


@override
int get hashCode => Object.hash(runtimeType,secretKey);

@override
String toString() {
  return 'TwoFactorAuthState.confirmingAuthenticator(secretKey: $secretKey)';
}


}

/// @nodoc
abstract mixin class _$ConfirmingAuthenticatorCopyWith<$Res> implements $TwoFactorAuthStateCopyWith<$Res> {
  factory _$ConfirmingAuthenticatorCopyWith(_ConfirmingAuthenticator value, $Res Function(_ConfirmingAuthenticator) _then) = __$ConfirmingAuthenticatorCopyWithImpl;
@useResult
$Res call({
 String secretKey
});




}
/// @nodoc
class __$ConfirmingAuthenticatorCopyWithImpl<$Res>
    implements _$ConfirmingAuthenticatorCopyWith<$Res> {
  __$ConfirmingAuthenticatorCopyWithImpl(this._self, this._then);

  final _ConfirmingAuthenticator _self;
  final $Res Function(_ConfirmingAuthenticator) _then;

/// Create a copy of TwoFactorAuthState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? secretKey = null,}) {
  return _then(_ConfirmingAuthenticator(
secretKey: null == secretKey ? _self.secretKey : secretKey // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _AuthenticatorCodeEntry implements TwoFactorAuthState {
  const _AuthenticatorCodeEntry({required this.secretKey, required final  List<String> recoveryCodes}): _recoveryCodes = recoveryCodes;
  

 final  String secretKey;
 final  List<String> _recoveryCodes;
 List<String> get recoveryCodes {
  if (_recoveryCodes is EqualUnmodifiableListView) return _recoveryCodes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_recoveryCodes);
}


/// Create a copy of TwoFactorAuthState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuthenticatorCodeEntryCopyWith<_AuthenticatorCodeEntry> get copyWith => __$AuthenticatorCodeEntryCopyWithImpl<_AuthenticatorCodeEntry>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuthenticatorCodeEntry&&(identical(other.secretKey, secretKey) || other.secretKey == secretKey)&&const DeepCollectionEquality().equals(other._recoveryCodes, _recoveryCodes));
}


@override
int get hashCode => Object.hash(runtimeType,secretKey,const DeepCollectionEquality().hash(_recoveryCodes));

@override
String toString() {
  return 'TwoFactorAuthState.authenticatorCodeEntry(secretKey: $secretKey, recoveryCodes: $recoveryCodes)';
}


}

/// @nodoc
abstract mixin class _$AuthenticatorCodeEntryCopyWith<$Res> implements $TwoFactorAuthStateCopyWith<$Res> {
  factory _$AuthenticatorCodeEntryCopyWith(_AuthenticatorCodeEntry value, $Res Function(_AuthenticatorCodeEntry) _then) = __$AuthenticatorCodeEntryCopyWithImpl;
@useResult
$Res call({
 String secretKey, List<String> recoveryCodes
});




}
/// @nodoc
class __$AuthenticatorCodeEntryCopyWithImpl<$Res>
    implements _$AuthenticatorCodeEntryCopyWith<$Res> {
  __$AuthenticatorCodeEntryCopyWithImpl(this._self, this._then);

  final _AuthenticatorCodeEntry _self;
  final $Res Function(_AuthenticatorCodeEntry) _then;

/// Create a copy of TwoFactorAuthState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? secretKey = null,Object? recoveryCodes = null,}) {
  return _then(_AuthenticatorCodeEntry(
secretKey: null == secretKey ? _self.secretKey : secretKey // ignore: cast_nullable_to_non_nullable
as String,recoveryCodes: null == recoveryCodes ? _self._recoveryCodes : recoveryCodes // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

/// @nodoc


class _VerifyingAuthenticatorCode implements TwoFactorAuthState {
  const _VerifyingAuthenticatorCode({required this.secretKey, required final  List<String> recoveryCodes}): _recoveryCodes = recoveryCodes;
  

 final  String secretKey;
 final  List<String> _recoveryCodes;
 List<String> get recoveryCodes {
  if (_recoveryCodes is EqualUnmodifiableListView) return _recoveryCodes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_recoveryCodes);
}


/// Create a copy of TwoFactorAuthState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VerifyingAuthenticatorCodeCopyWith<_VerifyingAuthenticatorCode> get copyWith => __$VerifyingAuthenticatorCodeCopyWithImpl<_VerifyingAuthenticatorCode>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _VerifyingAuthenticatorCode&&(identical(other.secretKey, secretKey) || other.secretKey == secretKey)&&const DeepCollectionEquality().equals(other._recoveryCodes, _recoveryCodes));
}


@override
int get hashCode => Object.hash(runtimeType,secretKey,const DeepCollectionEquality().hash(_recoveryCodes));

@override
String toString() {
  return 'TwoFactorAuthState.verifyingAuthenticatorCode(secretKey: $secretKey, recoveryCodes: $recoveryCodes)';
}


}

/// @nodoc
abstract mixin class _$VerifyingAuthenticatorCodeCopyWith<$Res> implements $TwoFactorAuthStateCopyWith<$Res> {
  factory _$VerifyingAuthenticatorCodeCopyWith(_VerifyingAuthenticatorCode value, $Res Function(_VerifyingAuthenticatorCode) _then) = __$VerifyingAuthenticatorCodeCopyWithImpl;
@useResult
$Res call({
 String secretKey, List<String> recoveryCodes
});




}
/// @nodoc
class __$VerifyingAuthenticatorCodeCopyWithImpl<$Res>
    implements _$VerifyingAuthenticatorCodeCopyWith<$Res> {
  __$VerifyingAuthenticatorCodeCopyWithImpl(this._self, this._then);

  final _VerifyingAuthenticatorCode _self;
  final $Res Function(_VerifyingAuthenticatorCode) _then;

/// Create a copy of TwoFactorAuthState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? secretKey = null,Object? recoveryCodes = null,}) {
  return _then(_VerifyingAuthenticatorCode(
secretKey: null == secretKey ? _self.secretKey : secretKey // ignore: cast_nullable_to_non_nullable
as String,recoveryCodes: null == recoveryCodes ? _self._recoveryCodes : recoveryCodes // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

/// @nodoc


class _AuthenticatorSetupSuccess implements TwoFactorAuthState {
  const _AuthenticatorSetupSuccess({required final  List<String> recoveryCodes, required this.message}): _recoveryCodes = recoveryCodes;
  

 final  List<String> _recoveryCodes;
 List<String> get recoveryCodes {
  if (_recoveryCodes is EqualUnmodifiableListView) return _recoveryCodes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_recoveryCodes);
}

 final  String message;

/// Create a copy of TwoFactorAuthState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuthenticatorSetupSuccessCopyWith<_AuthenticatorSetupSuccess> get copyWith => __$AuthenticatorSetupSuccessCopyWithImpl<_AuthenticatorSetupSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuthenticatorSetupSuccess&&const DeepCollectionEquality().equals(other._recoveryCodes, _recoveryCodes)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_recoveryCodes),message);

@override
String toString() {
  return 'TwoFactorAuthState.authenticatorSetupSuccess(recoveryCodes: $recoveryCodes, message: $message)';
}


}

/// @nodoc
abstract mixin class _$AuthenticatorSetupSuccessCopyWith<$Res> implements $TwoFactorAuthStateCopyWith<$Res> {
  factory _$AuthenticatorSetupSuccessCopyWith(_AuthenticatorSetupSuccess value, $Res Function(_AuthenticatorSetupSuccess) _then) = __$AuthenticatorSetupSuccessCopyWithImpl;
@useResult
$Res call({
 List<String> recoveryCodes, String message
});




}
/// @nodoc
class __$AuthenticatorSetupSuccessCopyWithImpl<$Res>
    implements _$AuthenticatorSetupSuccessCopyWith<$Res> {
  __$AuthenticatorSetupSuccessCopyWithImpl(this._self, this._then);

  final _AuthenticatorSetupSuccess _self;
  final $Res Function(_AuthenticatorSetupSuccess) _then;

/// Create a copy of TwoFactorAuthState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? recoveryCodes = null,Object? message = null,}) {
  return _then(_AuthenticatorSetupSuccess(
recoveryCodes: null == recoveryCodes ? _self._recoveryCodes : recoveryCodes // ignore: cast_nullable_to_non_nullable
as List<String>,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _BackupCodesView implements TwoFactorAuthState {
  const _BackupCodesView({required final  List<String> recoveryCodes}): _recoveryCodes = recoveryCodes;
  

 final  List<String> _recoveryCodes;
 List<String> get recoveryCodes {
  if (_recoveryCodes is EqualUnmodifiableListView) return _recoveryCodes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_recoveryCodes);
}


/// Create a copy of TwoFactorAuthState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BackupCodesViewCopyWith<_BackupCodesView> get copyWith => __$BackupCodesViewCopyWithImpl<_BackupCodesView>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BackupCodesView&&const DeepCollectionEquality().equals(other._recoveryCodes, _recoveryCodes));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_recoveryCodes));

@override
String toString() {
  return 'TwoFactorAuthState.backupCodesView(recoveryCodes: $recoveryCodes)';
}


}

/// @nodoc
abstract mixin class _$BackupCodesViewCopyWith<$Res> implements $TwoFactorAuthStateCopyWith<$Res> {
  factory _$BackupCodesViewCopyWith(_BackupCodesView value, $Res Function(_BackupCodesView) _then) = __$BackupCodesViewCopyWithImpl;
@useResult
$Res call({
 List<String> recoveryCodes
});




}
/// @nodoc
class __$BackupCodesViewCopyWithImpl<$Res>
    implements _$BackupCodesViewCopyWith<$Res> {
  __$BackupCodesViewCopyWithImpl(this._self, this._then);

  final _BackupCodesView _self;
  final $Res Function(_BackupCodesView) _then;

/// Create a copy of TwoFactorAuthState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? recoveryCodes = null,}) {
  return _then(_BackupCodesView(
recoveryCodes: null == recoveryCodes ? _self._recoveryCodes : recoveryCodes // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

/// @nodoc


class _Error implements TwoFactorAuthState {
  const _Error({required this.selectedMethod, required this.message});
  

 final  TwoFactorMethod selectedMethod;
 final  String message;

/// Create a copy of TwoFactorAuthState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ErrorCopyWith<_Error> get copyWith => __$ErrorCopyWithImpl<_Error>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Error&&(identical(other.selectedMethod, selectedMethod) || other.selectedMethod == selectedMethod)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,selectedMethod,message);

@override
String toString() {
  return 'TwoFactorAuthState.error(selectedMethod: $selectedMethod, message: $message)';
}


}

/// @nodoc
abstract mixin class _$ErrorCopyWith<$Res> implements $TwoFactorAuthStateCopyWith<$Res> {
  factory _$ErrorCopyWith(_Error value, $Res Function(_Error) _then) = __$ErrorCopyWithImpl;
@useResult
$Res call({
 TwoFactorMethod selectedMethod, String message
});




}
/// @nodoc
class __$ErrorCopyWithImpl<$Res>
    implements _$ErrorCopyWith<$Res> {
  __$ErrorCopyWithImpl(this._self, this._then);

  final _Error _self;
  final $Res Function(_Error) _then;

/// Create a copy of TwoFactorAuthState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? selectedMethod = null,Object? message = null,}) {
  return _then(_Error(
selectedMethod: null == selectedMethod ? _self.selectedMethod : selectedMethod // ignore: cast_nullable_to_non_nullable
as TwoFactorMethod,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _DisableError implements TwoFactorAuthState {
  const _DisableError({required this.currentMethod, required this.message});
  

 final  String currentMethod;
 final  String message;

/// Create a copy of TwoFactorAuthState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DisableErrorCopyWith<_DisableError> get copyWith => __$DisableErrorCopyWithImpl<_DisableError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DisableError&&(identical(other.currentMethod, currentMethod) || other.currentMethod == currentMethod)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,currentMethod,message);

@override
String toString() {
  return 'TwoFactorAuthState.disableError(currentMethod: $currentMethod, message: $message)';
}


}

/// @nodoc
abstract mixin class _$DisableErrorCopyWith<$Res> implements $TwoFactorAuthStateCopyWith<$Res> {
  factory _$DisableErrorCopyWith(_DisableError value, $Res Function(_DisableError) _then) = __$DisableErrorCopyWithImpl;
@useResult
$Res call({
 String currentMethod, String message
});




}
/// @nodoc
class __$DisableErrorCopyWithImpl<$Res>
    implements _$DisableErrorCopyWith<$Res> {
  __$DisableErrorCopyWithImpl(this._self, this._then);

  final _DisableError _self;
  final $Res Function(_DisableError) _then;

/// Create a copy of TwoFactorAuthState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? currentMethod = null,Object? message = null,}) {
  return _then(_DisableError(
currentMethod: null == currentMethod ? _self.currentMethod : currentMethod // ignore: cast_nullable_to_non_nullable
as String,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
