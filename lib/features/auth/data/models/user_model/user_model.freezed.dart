// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UserModel {

 int get id; String get name; String get username; String get email; String get phone; String get address; List<String> get roles; List<String> get permissions; bool get twoFactorEnabled; String? get twoFactorMethod; bool get requiresPasswordChange; String get mqttUsername; String get mqttPassword; bool get isSubscribed; String? get emailVerifiedAt; String get createdAt; String get updatedAt;
/// Create a copy of UserModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserModelCopyWith<UserModel> get copyWith => _$UserModelCopyWithImpl<UserModel>(this as UserModel, _$identity);

  /// Serializes this UserModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.username, username) || other.username == username)&&(identical(other.email, email) || other.email == email)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.address, address) || other.address == address)&&const DeepCollectionEquality().equals(other.roles, roles)&&const DeepCollectionEquality().equals(other.permissions, permissions)&&(identical(other.twoFactorEnabled, twoFactorEnabled) || other.twoFactorEnabled == twoFactorEnabled)&&(identical(other.twoFactorMethod, twoFactorMethod) || other.twoFactorMethod == twoFactorMethod)&&(identical(other.requiresPasswordChange, requiresPasswordChange) || other.requiresPasswordChange == requiresPasswordChange)&&(identical(other.mqttUsername, mqttUsername) || other.mqttUsername == mqttUsername)&&(identical(other.mqttPassword, mqttPassword) || other.mqttPassword == mqttPassword)&&(identical(other.isSubscribed, isSubscribed) || other.isSubscribed == isSubscribed)&&(identical(other.emailVerifiedAt, emailVerifiedAt) || other.emailVerifiedAt == emailVerifiedAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,username,email,phone,address,const DeepCollectionEquality().hash(roles),const DeepCollectionEquality().hash(permissions),twoFactorEnabled,twoFactorMethod,requiresPasswordChange,mqttUsername,mqttPassword,isSubscribed,emailVerifiedAt,createdAt,updatedAt);

@override
String toString() {
  return 'UserModel(id: $id, name: $name, username: $username, email: $email, phone: $phone, address: $address, roles: $roles, permissions: $permissions, twoFactorEnabled: $twoFactorEnabled, twoFactorMethod: $twoFactorMethod, requiresPasswordChange: $requiresPasswordChange, mqttUsername: $mqttUsername, mqttPassword: $mqttPassword, isSubscribed: $isSubscribed, emailVerifiedAt: $emailVerifiedAt, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class $UserModelCopyWith<$Res>  {
  factory $UserModelCopyWith(UserModel value, $Res Function(UserModel) _then) = _$UserModelCopyWithImpl;
@useResult
$Res call({
 int id, String name, String username, String email, String phone, String address, List<String> roles, List<String> permissions, bool twoFactorEnabled, String? twoFactorMethod, bool requiresPasswordChange, String mqttUsername, String mqttPassword, bool isSubscribed, String? emailVerifiedAt, String createdAt, String updatedAt
});




}
/// @nodoc
class _$UserModelCopyWithImpl<$Res>
    implements $UserModelCopyWith<$Res> {
  _$UserModelCopyWithImpl(this._self, this._then);

  final UserModel _self;
  final $Res Function(UserModel) _then;

/// Create a copy of UserModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? username = null,Object? email = null,Object? phone = null,Object? address = null,Object? roles = null,Object? permissions = null,Object? twoFactorEnabled = null,Object? twoFactorMethod = freezed,Object? requiresPasswordChange = null,Object? mqttUsername = null,Object? mqttPassword = null,Object? isSubscribed = null,Object? emailVerifiedAt = freezed,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,roles: null == roles ? _self.roles : roles // ignore: cast_nullable_to_non_nullable
as List<String>,permissions: null == permissions ? _self.permissions : permissions // ignore: cast_nullable_to_non_nullable
as List<String>,twoFactorEnabled: null == twoFactorEnabled ? _self.twoFactorEnabled : twoFactorEnabled // ignore: cast_nullable_to_non_nullable
as bool,twoFactorMethod: freezed == twoFactorMethod ? _self.twoFactorMethod : twoFactorMethod // ignore: cast_nullable_to_non_nullable
as String?,requiresPasswordChange: null == requiresPasswordChange ? _self.requiresPasswordChange : requiresPasswordChange // ignore: cast_nullable_to_non_nullable
as bool,mqttUsername: null == mqttUsername ? _self.mqttUsername : mqttUsername // ignore: cast_nullable_to_non_nullable
as String,mqttPassword: null == mqttPassword ? _self.mqttPassword : mqttPassword // ignore: cast_nullable_to_non_nullable
as String,isSubscribed: null == isSubscribed ? _self.isSubscribed : isSubscribed // ignore: cast_nullable_to_non_nullable
as bool,emailVerifiedAt: freezed == emailVerifiedAt ? _self.emailVerifiedAt : emailVerifiedAt // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [UserModel].
extension UserModelPatterns on UserModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserModel value)  $default,){
final _that = this;
switch (_that) {
case _UserModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserModel value)?  $default,){
final _that = this;
switch (_that) {
case _UserModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  String username,  String email,  String phone,  String address,  List<String> roles,  List<String> permissions,  bool twoFactorEnabled,  String? twoFactorMethod,  bool requiresPasswordChange,  String mqttUsername,  String mqttPassword,  bool isSubscribed,  String? emailVerifiedAt,  String createdAt,  String updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserModel() when $default != null:
return $default(_that.id,_that.name,_that.username,_that.email,_that.phone,_that.address,_that.roles,_that.permissions,_that.twoFactorEnabled,_that.twoFactorMethod,_that.requiresPasswordChange,_that.mqttUsername,_that.mqttPassword,_that.isSubscribed,_that.emailVerifiedAt,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  String username,  String email,  String phone,  String address,  List<String> roles,  List<String> permissions,  bool twoFactorEnabled,  String? twoFactorMethod,  bool requiresPasswordChange,  String mqttUsername,  String mqttPassword,  bool isSubscribed,  String? emailVerifiedAt,  String createdAt,  String updatedAt)  $default,) {final _that = this;
switch (_that) {
case _UserModel():
return $default(_that.id,_that.name,_that.username,_that.email,_that.phone,_that.address,_that.roles,_that.permissions,_that.twoFactorEnabled,_that.twoFactorMethod,_that.requiresPasswordChange,_that.mqttUsername,_that.mqttPassword,_that.isSubscribed,_that.emailVerifiedAt,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  String username,  String email,  String phone,  String address,  List<String> roles,  List<String> permissions,  bool twoFactorEnabled,  String? twoFactorMethod,  bool requiresPasswordChange,  String mqttUsername,  String mqttPassword,  bool isSubscribed,  String? emailVerifiedAt,  String createdAt,  String updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _UserModel() when $default != null:
return $default(_that.id,_that.name,_that.username,_that.email,_that.phone,_that.address,_that.roles,_that.permissions,_that.twoFactorEnabled,_that.twoFactorMethod,_that.requiresPasswordChange,_that.mqttUsername,_that.mqttPassword,_that.isSubscribed,_that.emailVerifiedAt,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserModel extends UserModel {
  const _UserModel({required this.id, required this.name, required this.username, required this.email, required this.phone, required this.address, required final  List<String> roles, required final  List<String> permissions, required this.twoFactorEnabled, required this.twoFactorMethod, required this.requiresPasswordChange, required this.mqttUsername, required this.mqttPassword, required this.isSubscribed, required this.emailVerifiedAt, required this.createdAt, required this.updatedAt}): _roles = roles,_permissions = permissions,super._();
  factory _UserModel.fromJson(Map<String, dynamic> json) => _$UserModelFromJson(json);

@override final  int id;
@override final  String name;
@override final  String username;
@override final  String email;
@override final  String phone;
@override final  String address;
 final  List<String> _roles;
@override List<String> get roles {
  if (_roles is EqualUnmodifiableListView) return _roles;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_roles);
}

 final  List<String> _permissions;
@override List<String> get permissions {
  if (_permissions is EqualUnmodifiableListView) return _permissions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_permissions);
}

@override final  bool twoFactorEnabled;
@override final  String? twoFactorMethod;
@override final  bool requiresPasswordChange;
@override final  String mqttUsername;
@override final  String mqttPassword;
@override final  bool isSubscribed;
@override final  String? emailVerifiedAt;
@override final  String createdAt;
@override final  String updatedAt;

/// Create a copy of UserModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserModelCopyWith<_UserModel> get copyWith => __$UserModelCopyWithImpl<_UserModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.username, username) || other.username == username)&&(identical(other.email, email) || other.email == email)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.address, address) || other.address == address)&&const DeepCollectionEquality().equals(other._roles, _roles)&&const DeepCollectionEquality().equals(other._permissions, _permissions)&&(identical(other.twoFactorEnabled, twoFactorEnabled) || other.twoFactorEnabled == twoFactorEnabled)&&(identical(other.twoFactorMethod, twoFactorMethod) || other.twoFactorMethod == twoFactorMethod)&&(identical(other.requiresPasswordChange, requiresPasswordChange) || other.requiresPasswordChange == requiresPasswordChange)&&(identical(other.mqttUsername, mqttUsername) || other.mqttUsername == mqttUsername)&&(identical(other.mqttPassword, mqttPassword) || other.mqttPassword == mqttPassword)&&(identical(other.isSubscribed, isSubscribed) || other.isSubscribed == isSubscribed)&&(identical(other.emailVerifiedAt, emailVerifiedAt) || other.emailVerifiedAt == emailVerifiedAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,username,email,phone,address,const DeepCollectionEquality().hash(_roles),const DeepCollectionEquality().hash(_permissions),twoFactorEnabled,twoFactorMethod,requiresPasswordChange,mqttUsername,mqttPassword,isSubscribed,emailVerifiedAt,createdAt,updatedAt);

@override
String toString() {
  return 'UserModel(id: $id, name: $name, username: $username, email: $email, phone: $phone, address: $address, roles: $roles, permissions: $permissions, twoFactorEnabled: $twoFactorEnabled, twoFactorMethod: $twoFactorMethod, requiresPasswordChange: $requiresPasswordChange, mqttUsername: $mqttUsername, mqttPassword: $mqttPassword, isSubscribed: $isSubscribed, emailVerifiedAt: $emailVerifiedAt, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$UserModelCopyWith<$Res> implements $UserModelCopyWith<$Res> {
  factory _$UserModelCopyWith(_UserModel value, $Res Function(_UserModel) _then) = __$UserModelCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, String username, String email, String phone, String address, List<String> roles, List<String> permissions, bool twoFactorEnabled, String? twoFactorMethod, bool requiresPasswordChange, String mqttUsername, String mqttPassword, bool isSubscribed, String? emailVerifiedAt, String createdAt, String updatedAt
});




}
/// @nodoc
class __$UserModelCopyWithImpl<$Res>
    implements _$UserModelCopyWith<$Res> {
  __$UserModelCopyWithImpl(this._self, this._then);

  final _UserModel _self;
  final $Res Function(_UserModel) _then;

/// Create a copy of UserModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? username = null,Object? email = null,Object? phone = null,Object? address = null,Object? roles = null,Object? permissions = null,Object? twoFactorEnabled = null,Object? twoFactorMethod = freezed,Object? requiresPasswordChange = null,Object? mqttUsername = null,Object? mqttPassword = null,Object? isSubscribed = null,Object? emailVerifiedAt = freezed,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(_UserModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,roles: null == roles ? _self._roles : roles // ignore: cast_nullable_to_non_nullable
as List<String>,permissions: null == permissions ? _self._permissions : permissions // ignore: cast_nullable_to_non_nullable
as List<String>,twoFactorEnabled: null == twoFactorEnabled ? _self.twoFactorEnabled : twoFactorEnabled // ignore: cast_nullable_to_non_nullable
as bool,twoFactorMethod: freezed == twoFactorMethod ? _self.twoFactorMethod : twoFactorMethod // ignore: cast_nullable_to_non_nullable
as String?,requiresPasswordChange: null == requiresPasswordChange ? _self.requiresPasswordChange : requiresPasswordChange // ignore: cast_nullable_to_non_nullable
as bool,mqttUsername: null == mqttUsername ? _self.mqttUsername : mqttUsername // ignore: cast_nullable_to_non_nullable
as String,mqttPassword: null == mqttPassword ? _self.mqttPassword : mqttPassword // ignore: cast_nullable_to_non_nullable
as String,isSubscribed: null == isSubscribed ? _self.isSubscribed : isSubscribed // ignore: cast_nullable_to_non_nullable
as bool,emailVerifiedAt: freezed == emailVerifiedAt ? _self.emailVerifiedAt : emailVerifiedAt // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
