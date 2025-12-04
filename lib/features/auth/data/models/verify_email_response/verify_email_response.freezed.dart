// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'verify_email_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$VerifyEmailResponse implements DiagnosticableTreeMixin {

 UserModel get user; AuthTokensModel get tokens;
/// Create a copy of VerifyEmailResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VerifyEmailResponseCopyWith<VerifyEmailResponse> get copyWith => _$VerifyEmailResponseCopyWithImpl<VerifyEmailResponse>(this as VerifyEmailResponse, _$identity);

  /// Serializes this VerifyEmailResponse to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'VerifyEmailResponse'))
    ..add(DiagnosticsProperty('user', user))..add(DiagnosticsProperty('tokens', tokens));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VerifyEmailResponse&&(identical(other.user, user) || other.user == user)&&(identical(other.tokens, tokens) || other.tokens == tokens));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,user,tokens);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'VerifyEmailResponse(user: $user, tokens: $tokens)';
}


}

/// @nodoc
abstract mixin class $VerifyEmailResponseCopyWith<$Res>  {
  factory $VerifyEmailResponseCopyWith(VerifyEmailResponse value, $Res Function(VerifyEmailResponse) _then) = _$VerifyEmailResponseCopyWithImpl;
@useResult
$Res call({
 UserModel user, AuthTokensModel tokens
});


$UserModelCopyWith<$Res> get user;$AuthTokensModelCopyWith<$Res> get tokens;

}
/// @nodoc
class _$VerifyEmailResponseCopyWithImpl<$Res>
    implements $VerifyEmailResponseCopyWith<$Res> {
  _$VerifyEmailResponseCopyWithImpl(this._self, this._then);

  final VerifyEmailResponse _self;
  final $Res Function(VerifyEmailResponse) _then;

/// Create a copy of VerifyEmailResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? user = null,Object? tokens = null,}) {
  return _then(_self.copyWith(
user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as UserModel,tokens: null == tokens ? _self.tokens : tokens // ignore: cast_nullable_to_non_nullable
as AuthTokensModel,
  ));
}
/// Create a copy of VerifyEmailResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserModelCopyWith<$Res> get user {
  
  return $UserModelCopyWith<$Res>(_self.user, (value) {
    return _then(_self.copyWith(user: value));
  });
}/// Create a copy of VerifyEmailResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AuthTokensModelCopyWith<$Res> get tokens {
  
  return $AuthTokensModelCopyWith<$Res>(_self.tokens, (value) {
    return _then(_self.copyWith(tokens: value));
  });
}
}


/// Adds pattern-matching-related methods to [VerifyEmailResponse].
extension VerifyEmailResponsePatterns on VerifyEmailResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VerifyEmailResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VerifyEmailResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VerifyEmailResponse value)  $default,){
final _that = this;
switch (_that) {
case _VerifyEmailResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VerifyEmailResponse value)?  $default,){
final _that = this;
switch (_that) {
case _VerifyEmailResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( UserModel user,  AuthTokensModel tokens)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VerifyEmailResponse() when $default != null:
return $default(_that.user,_that.tokens);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( UserModel user,  AuthTokensModel tokens)  $default,) {final _that = this;
switch (_that) {
case _VerifyEmailResponse():
return $default(_that.user,_that.tokens);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( UserModel user,  AuthTokensModel tokens)?  $default,) {final _that = this;
switch (_that) {
case _VerifyEmailResponse() when $default != null:
return $default(_that.user,_that.tokens);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _VerifyEmailResponse extends VerifyEmailResponse with DiagnosticableTreeMixin {
  const _VerifyEmailResponse({required this.user, required this.tokens}): super._();
  factory _VerifyEmailResponse.fromJson(Map<String, dynamic> json) => _$VerifyEmailResponseFromJson(json);

@override final  UserModel user;
@override final  AuthTokensModel tokens;

/// Create a copy of VerifyEmailResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VerifyEmailResponseCopyWith<_VerifyEmailResponse> get copyWith => __$VerifyEmailResponseCopyWithImpl<_VerifyEmailResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VerifyEmailResponseToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'VerifyEmailResponse'))
    ..add(DiagnosticsProperty('user', user))..add(DiagnosticsProperty('tokens', tokens));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _VerifyEmailResponse&&(identical(other.user, user) || other.user == user)&&(identical(other.tokens, tokens) || other.tokens == tokens));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,user,tokens);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'VerifyEmailResponse(user: $user, tokens: $tokens)';
}


}

/// @nodoc
abstract mixin class _$VerifyEmailResponseCopyWith<$Res> implements $VerifyEmailResponseCopyWith<$Res> {
  factory _$VerifyEmailResponseCopyWith(_VerifyEmailResponse value, $Res Function(_VerifyEmailResponse) _then) = __$VerifyEmailResponseCopyWithImpl;
@override @useResult
$Res call({
 UserModel user, AuthTokensModel tokens
});


@override $UserModelCopyWith<$Res> get user;@override $AuthTokensModelCopyWith<$Res> get tokens;

}
/// @nodoc
class __$VerifyEmailResponseCopyWithImpl<$Res>
    implements _$VerifyEmailResponseCopyWith<$Res> {
  __$VerifyEmailResponseCopyWithImpl(this._self, this._then);

  final _VerifyEmailResponse _self;
  final $Res Function(_VerifyEmailResponse) _then;

/// Create a copy of VerifyEmailResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? user = null,Object? tokens = null,}) {
  return _then(_VerifyEmailResponse(
user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as UserModel,tokens: null == tokens ? _self.tokens : tokens // ignore: cast_nullable_to_non_nullable
as AuthTokensModel,
  ));
}

/// Create a copy of VerifyEmailResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserModelCopyWith<$Res> get user {
  
  return $UserModelCopyWith<$Res>(_self.user, (value) {
    return _then(_self.copyWith(user: value));
  });
}/// Create a copy of VerifyEmailResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AuthTokensModelCopyWith<$Res> get tokens {
  
  return $AuthTokensModelCopyWith<$Res>(_self.tokens, (value) {
    return _then(_self.copyWith(tokens: value));
  });
}
}

// dart format on
