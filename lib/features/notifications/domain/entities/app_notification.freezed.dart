// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'app_notification.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AppNotification {

 int get id; String get title; String get body; bool get read; NotificationType get type; NotificationData? get data; DateTime get timestamp;
/// Create a copy of AppNotification
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppNotificationCopyWith<AppNotification> get copyWith => _$AppNotificationCopyWithImpl<AppNotification>(this as AppNotification, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppNotification&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.body, body) || other.body == body)&&(identical(other.read, read) || other.read == read)&&(identical(other.type, type) || other.type == type)&&(identical(other.data, data) || other.data == data)&&(identical(other.timestamp, timestamp) || other.timestamp == timestamp));
}


@override
int get hashCode => Object.hash(runtimeType,id,title,body,read,type,data,timestamp);

@override
String toString() {
  return 'AppNotification(id: $id, title: $title, body: $body, read: $read, type: $type, data: $data, timestamp: $timestamp)';
}


}

/// @nodoc
abstract mixin class $AppNotificationCopyWith<$Res>  {
  factory $AppNotificationCopyWith(AppNotification value, $Res Function(AppNotification) _then) = _$AppNotificationCopyWithImpl;
@useResult
$Res call({
 int id, String title, String body, bool read, NotificationType type, NotificationData? data, DateTime timestamp
});


$NotificationDataCopyWith<$Res>? get data;

}
/// @nodoc
class _$AppNotificationCopyWithImpl<$Res>
    implements $AppNotificationCopyWith<$Res> {
  _$AppNotificationCopyWithImpl(this._self, this._then);

  final AppNotification _self;
  final $Res Function(AppNotification) _then;

/// Create a copy of AppNotification
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? body = null,Object? read = null,Object? type = null,Object? data = freezed,Object? timestamp = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,read: null == read ? _self.read : read // ignore: cast_nullable_to_non_nullable
as bool,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as NotificationType,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as NotificationData?,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}
/// Create a copy of AppNotification
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NotificationDataCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $NotificationDataCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// Adds pattern-matching-related methods to [AppNotification].
extension AppNotificationPatterns on AppNotification {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AppNotification value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AppNotification() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AppNotification value)  $default,){
final _that = this;
switch (_that) {
case _AppNotification():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AppNotification value)?  $default,){
final _that = this;
switch (_that) {
case _AppNotification() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String title,  String body,  bool read,  NotificationType type,  NotificationData? data,  DateTime timestamp)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AppNotification() when $default != null:
return $default(_that.id,_that.title,_that.body,_that.read,_that.type,_that.data,_that.timestamp);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String title,  String body,  bool read,  NotificationType type,  NotificationData? data,  DateTime timestamp)  $default,) {final _that = this;
switch (_that) {
case _AppNotification():
return $default(_that.id,_that.title,_that.body,_that.read,_that.type,_that.data,_that.timestamp);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String title,  String body,  bool read,  NotificationType type,  NotificationData? data,  DateTime timestamp)?  $default,) {final _that = this;
switch (_that) {
case _AppNotification() when $default != null:
return $default(_that.id,_that.title,_that.body,_that.read,_that.type,_that.data,_that.timestamp);case _:
  return null;

}
}

}

/// @nodoc


class _AppNotification implements AppNotification {
  const _AppNotification({required this.id, required this.title, required this.body, required this.read, required this.type, this.data, required this.timestamp});
  

@override final  int id;
@override final  String title;
@override final  String body;
@override final  bool read;
@override final  NotificationType type;
@override final  NotificationData? data;
@override final  DateTime timestamp;

/// Create a copy of AppNotification
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppNotificationCopyWith<_AppNotification> get copyWith => __$AppNotificationCopyWithImpl<_AppNotification>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppNotification&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.body, body) || other.body == body)&&(identical(other.read, read) || other.read == read)&&(identical(other.type, type) || other.type == type)&&(identical(other.data, data) || other.data == data)&&(identical(other.timestamp, timestamp) || other.timestamp == timestamp));
}


@override
int get hashCode => Object.hash(runtimeType,id,title,body,read,type,data,timestamp);

@override
String toString() {
  return 'AppNotification(id: $id, title: $title, body: $body, read: $read, type: $type, data: $data, timestamp: $timestamp)';
}


}

/// @nodoc
abstract mixin class _$AppNotificationCopyWith<$Res> implements $AppNotificationCopyWith<$Res> {
  factory _$AppNotificationCopyWith(_AppNotification value, $Res Function(_AppNotification) _then) = __$AppNotificationCopyWithImpl;
@override @useResult
$Res call({
 int id, String title, String body, bool read, NotificationType type, NotificationData? data, DateTime timestamp
});


@override $NotificationDataCopyWith<$Res>? get data;

}
/// @nodoc
class __$AppNotificationCopyWithImpl<$Res>
    implements _$AppNotificationCopyWith<$Res> {
  __$AppNotificationCopyWithImpl(this._self, this._then);

  final _AppNotification _self;
  final $Res Function(_AppNotification) _then;

/// Create a copy of AppNotification
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? body = null,Object? read = null,Object? type = null,Object? data = freezed,Object? timestamp = null,}) {
  return _then(_AppNotification(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,read: null == read ? _self.read : read // ignore: cast_nullable_to_non_nullable
as bool,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as NotificationType,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as NotificationData?,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

/// Create a copy of AppNotification
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NotificationDataCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $NotificationDataCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}

/// @nodoc
mixin _$NotificationData {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationData);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NotificationData()';
}


}

/// @nodoc
class $NotificationDataCopyWith<$Res>  {
$NotificationDataCopyWith(NotificationData _, $Res Function(NotificationData) __);
}


/// Adds pattern-matching-related methods to [NotificationData].
extension NotificationDataPatterns on NotificationData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( DeviceData value)?  device,TResult Function( SubscriptionData value)?  subscription,TResult Function( SystemData value)?  system,required TResult orElse(),}){
final _that = this;
switch (_that) {
case DeviceData() when device != null:
return device(_that);case SubscriptionData() when subscription != null:
return subscription(_that);case SystemData() when system != null:
return system(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( DeviceData value)  device,required TResult Function( SubscriptionData value)  subscription,required TResult Function( SystemData value)  system,}){
final _that = this;
switch (_that) {
case DeviceData():
return device(_that);case SubscriptionData():
return subscription(_that);case SystemData():
return system(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( DeviceData value)?  device,TResult? Function( SubscriptionData value)?  subscription,TResult? Function( SystemData value)?  system,}){
final _that = this;
switch (_that) {
case DeviceData() when device != null:
return device(_that);case SubscriptionData() when subscription != null:
return subscription(_that);case SystemData() when system != null:
return system(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String deviceToken,  String deviceType,  String alertType,  String value,  String? threshold)?  device,TResult Function( String subscriptionId,  String planName,  String expiresAt,  String? daysRemaining)?  subscription,TResult Function()?  system,required TResult orElse(),}) {final _that = this;
switch (_that) {
case DeviceData() when device != null:
return device(_that.deviceToken,_that.deviceType,_that.alertType,_that.value,_that.threshold);case SubscriptionData() when subscription != null:
return subscription(_that.subscriptionId,_that.planName,_that.expiresAt,_that.daysRemaining);case SystemData() when system != null:
return system();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String deviceToken,  String deviceType,  String alertType,  String value,  String? threshold)  device,required TResult Function( String subscriptionId,  String planName,  String expiresAt,  String? daysRemaining)  subscription,required TResult Function()  system,}) {final _that = this;
switch (_that) {
case DeviceData():
return device(_that.deviceToken,_that.deviceType,_that.alertType,_that.value,_that.threshold);case SubscriptionData():
return subscription(_that.subscriptionId,_that.planName,_that.expiresAt,_that.daysRemaining);case SystemData():
return system();case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String deviceToken,  String deviceType,  String alertType,  String value,  String? threshold)?  device,TResult? Function( String subscriptionId,  String planName,  String expiresAt,  String? daysRemaining)?  subscription,TResult? Function()?  system,}) {final _that = this;
switch (_that) {
case DeviceData() when device != null:
return device(_that.deviceToken,_that.deviceType,_that.alertType,_that.value,_that.threshold);case SubscriptionData() when subscription != null:
return subscription(_that.subscriptionId,_that.planName,_that.expiresAt,_that.daysRemaining);case SystemData() when system != null:
return system();case _:
  return null;

}
}

}

/// @nodoc


class DeviceData implements NotificationData {
  const DeviceData({required this.deviceToken, required this.deviceType, required this.alertType, required this.value, this.threshold});
  

 final  String deviceToken;
 final  String deviceType;
 final  String alertType;
 final  String value;
 final  String? threshold;

/// Create a copy of NotificationData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeviceDataCopyWith<DeviceData> get copyWith => _$DeviceDataCopyWithImpl<DeviceData>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeviceData&&(identical(other.deviceToken, deviceToken) || other.deviceToken == deviceToken)&&(identical(other.deviceType, deviceType) || other.deviceType == deviceType)&&(identical(other.alertType, alertType) || other.alertType == alertType)&&(identical(other.value, value) || other.value == value)&&(identical(other.threshold, threshold) || other.threshold == threshold));
}


@override
int get hashCode => Object.hash(runtimeType,deviceToken,deviceType,alertType,value,threshold);

@override
String toString() {
  return 'NotificationData.device(deviceToken: $deviceToken, deviceType: $deviceType, alertType: $alertType, value: $value, threshold: $threshold)';
}


}

/// @nodoc
abstract mixin class $DeviceDataCopyWith<$Res> implements $NotificationDataCopyWith<$Res> {
  factory $DeviceDataCopyWith(DeviceData value, $Res Function(DeviceData) _then) = _$DeviceDataCopyWithImpl;
@useResult
$Res call({
 String deviceToken, String deviceType, String alertType, String value, String? threshold
});




}
/// @nodoc
class _$DeviceDataCopyWithImpl<$Res>
    implements $DeviceDataCopyWith<$Res> {
  _$DeviceDataCopyWithImpl(this._self, this._then);

  final DeviceData _self;
  final $Res Function(DeviceData) _then;

/// Create a copy of NotificationData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? deviceToken = null,Object? deviceType = null,Object? alertType = null,Object? value = null,Object? threshold = freezed,}) {
  return _then(DeviceData(
deviceToken: null == deviceToken ? _self.deviceToken : deviceToken // ignore: cast_nullable_to_non_nullable
as String,deviceType: null == deviceType ? _self.deviceType : deviceType // ignore: cast_nullable_to_non_nullable
as String,alertType: null == alertType ? _self.alertType : alertType // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,threshold: freezed == threshold ? _self.threshold : threshold // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class SubscriptionData implements NotificationData {
  const SubscriptionData({required this.subscriptionId, required this.planName, required this.expiresAt, this.daysRemaining});
  

 final  String subscriptionId;
 final  String planName;
 final  String expiresAt;
 final  String? daysRemaining;

/// Create a copy of NotificationData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SubscriptionDataCopyWith<SubscriptionData> get copyWith => _$SubscriptionDataCopyWithImpl<SubscriptionData>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SubscriptionData&&(identical(other.subscriptionId, subscriptionId) || other.subscriptionId == subscriptionId)&&(identical(other.planName, planName) || other.planName == planName)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt)&&(identical(other.daysRemaining, daysRemaining) || other.daysRemaining == daysRemaining));
}


@override
int get hashCode => Object.hash(runtimeType,subscriptionId,planName,expiresAt,daysRemaining);

@override
String toString() {
  return 'NotificationData.subscription(subscriptionId: $subscriptionId, planName: $planName, expiresAt: $expiresAt, daysRemaining: $daysRemaining)';
}


}

/// @nodoc
abstract mixin class $SubscriptionDataCopyWith<$Res> implements $NotificationDataCopyWith<$Res> {
  factory $SubscriptionDataCopyWith(SubscriptionData value, $Res Function(SubscriptionData) _then) = _$SubscriptionDataCopyWithImpl;
@useResult
$Res call({
 String subscriptionId, String planName, String expiresAt, String? daysRemaining
});




}
/// @nodoc
class _$SubscriptionDataCopyWithImpl<$Res>
    implements $SubscriptionDataCopyWith<$Res> {
  _$SubscriptionDataCopyWithImpl(this._self, this._then);

  final SubscriptionData _self;
  final $Res Function(SubscriptionData) _then;

/// Create a copy of NotificationData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? subscriptionId = null,Object? planName = null,Object? expiresAt = null,Object? daysRemaining = freezed,}) {
  return _then(SubscriptionData(
subscriptionId: null == subscriptionId ? _self.subscriptionId : subscriptionId // ignore: cast_nullable_to_non_nullable
as String,planName: null == planName ? _self.planName : planName // ignore: cast_nullable_to_non_nullable
as String,expiresAt: null == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as String,daysRemaining: freezed == daysRemaining ? _self.daysRemaining : daysRemaining // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class SystemData implements NotificationData {
  const SystemData();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SystemData);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NotificationData.system()';
}


}




// dart format on
