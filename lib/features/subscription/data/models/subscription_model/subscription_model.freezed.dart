// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'subscription_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SubscriptionModel {

 int get id; SubscriptionPlanModel get plan; String get planName; DateTime get startsAt; DateTime get endsAt; String get status; double get pricePaid; String get pricePaidFormatted; String get paymentMethod; String? get transactionNumber; String? get notes; bool get isActive; bool get isExpired; int get daysRemaining; DateTime get createdAt;
/// Create a copy of SubscriptionModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SubscriptionModelCopyWith<SubscriptionModel> get copyWith => _$SubscriptionModelCopyWithImpl<SubscriptionModel>(this as SubscriptionModel, _$identity);

  /// Serializes this SubscriptionModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SubscriptionModel&&(identical(other.id, id) || other.id == id)&&(identical(other.plan, plan) || other.plan == plan)&&(identical(other.planName, planName) || other.planName == planName)&&(identical(other.startsAt, startsAt) || other.startsAt == startsAt)&&(identical(other.endsAt, endsAt) || other.endsAt == endsAt)&&(identical(other.status, status) || other.status == status)&&(identical(other.pricePaid, pricePaid) || other.pricePaid == pricePaid)&&(identical(other.pricePaidFormatted, pricePaidFormatted) || other.pricePaidFormatted == pricePaidFormatted)&&(identical(other.paymentMethod, paymentMethod) || other.paymentMethod == paymentMethod)&&(identical(other.transactionNumber, transactionNumber) || other.transactionNumber == transactionNumber)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.isExpired, isExpired) || other.isExpired == isExpired)&&(identical(other.daysRemaining, daysRemaining) || other.daysRemaining == daysRemaining)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,plan,planName,startsAt,endsAt,status,pricePaid,pricePaidFormatted,paymentMethod,transactionNumber,notes,isActive,isExpired,daysRemaining,createdAt);

@override
String toString() {
  return 'SubscriptionModel(id: $id, plan: $plan, planName: $planName, startsAt: $startsAt, endsAt: $endsAt, status: $status, pricePaid: $pricePaid, pricePaidFormatted: $pricePaidFormatted, paymentMethod: $paymentMethod, transactionNumber: $transactionNumber, notes: $notes, isActive: $isActive, isExpired: $isExpired, daysRemaining: $daysRemaining, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $SubscriptionModelCopyWith<$Res>  {
  factory $SubscriptionModelCopyWith(SubscriptionModel value, $Res Function(SubscriptionModel) _then) = _$SubscriptionModelCopyWithImpl;
@useResult
$Res call({
 int id, SubscriptionPlanModel plan, String planName, DateTime startsAt, DateTime endsAt, String status, double pricePaid, String pricePaidFormatted, String paymentMethod, String? transactionNumber, String? notes, bool isActive, bool isExpired, int daysRemaining, DateTime createdAt
});


$SubscriptionPlanModelCopyWith<$Res> get plan;

}
/// @nodoc
class _$SubscriptionModelCopyWithImpl<$Res>
    implements $SubscriptionModelCopyWith<$Res> {
  _$SubscriptionModelCopyWithImpl(this._self, this._then);

  final SubscriptionModel _self;
  final $Res Function(SubscriptionModel) _then;

/// Create a copy of SubscriptionModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? plan = null,Object? planName = null,Object? startsAt = null,Object? endsAt = null,Object? status = null,Object? pricePaid = null,Object? pricePaidFormatted = null,Object? paymentMethod = null,Object? transactionNumber = freezed,Object? notes = freezed,Object? isActive = null,Object? isExpired = null,Object? daysRemaining = null,Object? createdAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,plan: null == plan ? _self.plan : plan // ignore: cast_nullable_to_non_nullable
as SubscriptionPlanModel,planName: null == planName ? _self.planName : planName // ignore: cast_nullable_to_non_nullable
as String,startsAt: null == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as DateTime,endsAt: null == endsAt ? _self.endsAt : endsAt // ignore: cast_nullable_to_non_nullable
as DateTime,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,pricePaid: null == pricePaid ? _self.pricePaid : pricePaid // ignore: cast_nullable_to_non_nullable
as double,pricePaidFormatted: null == pricePaidFormatted ? _self.pricePaidFormatted : pricePaidFormatted // ignore: cast_nullable_to_non_nullable
as String,paymentMethod: null == paymentMethod ? _self.paymentMethod : paymentMethod // ignore: cast_nullable_to_non_nullable
as String,transactionNumber: freezed == transactionNumber ? _self.transactionNumber : transactionNumber // ignore: cast_nullable_to_non_nullable
as String?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,isExpired: null == isExpired ? _self.isExpired : isExpired // ignore: cast_nullable_to_non_nullable
as bool,daysRemaining: null == daysRemaining ? _self.daysRemaining : daysRemaining // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}
/// Create a copy of SubscriptionModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SubscriptionPlanModelCopyWith<$Res> get plan {
  
  return $SubscriptionPlanModelCopyWith<$Res>(_self.plan, (value) {
    return _then(_self.copyWith(plan: value));
  });
}
}


/// Adds pattern-matching-related methods to [SubscriptionModel].
extension SubscriptionModelPatterns on SubscriptionModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SubscriptionModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SubscriptionModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SubscriptionModel value)  $default,){
final _that = this;
switch (_that) {
case _SubscriptionModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SubscriptionModel value)?  $default,){
final _that = this;
switch (_that) {
case _SubscriptionModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  SubscriptionPlanModel plan,  String planName,  DateTime startsAt,  DateTime endsAt,  String status,  double pricePaid,  String pricePaidFormatted,  String paymentMethod,  String? transactionNumber,  String? notes,  bool isActive,  bool isExpired,  int daysRemaining,  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SubscriptionModel() when $default != null:
return $default(_that.id,_that.plan,_that.planName,_that.startsAt,_that.endsAt,_that.status,_that.pricePaid,_that.pricePaidFormatted,_that.paymentMethod,_that.transactionNumber,_that.notes,_that.isActive,_that.isExpired,_that.daysRemaining,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  SubscriptionPlanModel plan,  String planName,  DateTime startsAt,  DateTime endsAt,  String status,  double pricePaid,  String pricePaidFormatted,  String paymentMethod,  String? transactionNumber,  String? notes,  bool isActive,  bool isExpired,  int daysRemaining,  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _SubscriptionModel():
return $default(_that.id,_that.plan,_that.planName,_that.startsAt,_that.endsAt,_that.status,_that.pricePaid,_that.pricePaidFormatted,_that.paymentMethod,_that.transactionNumber,_that.notes,_that.isActive,_that.isExpired,_that.daysRemaining,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  SubscriptionPlanModel plan,  String planName,  DateTime startsAt,  DateTime endsAt,  String status,  double pricePaid,  String pricePaidFormatted,  String paymentMethod,  String? transactionNumber,  String? notes,  bool isActive,  bool isExpired,  int daysRemaining,  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _SubscriptionModel() when $default != null:
return $default(_that.id,_that.plan,_that.planName,_that.startsAt,_that.endsAt,_that.status,_that.pricePaid,_that.pricePaidFormatted,_that.paymentMethod,_that.transactionNumber,_that.notes,_that.isActive,_that.isExpired,_that.daysRemaining,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SubscriptionModel extends SubscriptionModel {
  const _SubscriptionModel({required this.id, required this.plan, required this.planName, required this.startsAt, required this.endsAt, required this.status, required this.pricePaid, required this.pricePaidFormatted, required this.paymentMethod, this.transactionNumber, this.notes, required this.isActive, required this.isExpired, required this.daysRemaining, required this.createdAt}): super._();
  factory _SubscriptionModel.fromJson(Map<String, dynamic> json) => _$SubscriptionModelFromJson(json);

@override final  int id;
@override final  SubscriptionPlanModel plan;
@override final  String planName;
@override final  DateTime startsAt;
@override final  DateTime endsAt;
@override final  String status;
@override final  double pricePaid;
@override final  String pricePaidFormatted;
@override final  String paymentMethod;
@override final  String? transactionNumber;
@override final  String? notes;
@override final  bool isActive;
@override final  bool isExpired;
@override final  int daysRemaining;
@override final  DateTime createdAt;

/// Create a copy of SubscriptionModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SubscriptionModelCopyWith<_SubscriptionModel> get copyWith => __$SubscriptionModelCopyWithImpl<_SubscriptionModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SubscriptionModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SubscriptionModel&&(identical(other.id, id) || other.id == id)&&(identical(other.plan, plan) || other.plan == plan)&&(identical(other.planName, planName) || other.planName == planName)&&(identical(other.startsAt, startsAt) || other.startsAt == startsAt)&&(identical(other.endsAt, endsAt) || other.endsAt == endsAt)&&(identical(other.status, status) || other.status == status)&&(identical(other.pricePaid, pricePaid) || other.pricePaid == pricePaid)&&(identical(other.pricePaidFormatted, pricePaidFormatted) || other.pricePaidFormatted == pricePaidFormatted)&&(identical(other.paymentMethod, paymentMethod) || other.paymentMethod == paymentMethod)&&(identical(other.transactionNumber, transactionNumber) || other.transactionNumber == transactionNumber)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.isExpired, isExpired) || other.isExpired == isExpired)&&(identical(other.daysRemaining, daysRemaining) || other.daysRemaining == daysRemaining)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,plan,planName,startsAt,endsAt,status,pricePaid,pricePaidFormatted,paymentMethod,transactionNumber,notes,isActive,isExpired,daysRemaining,createdAt);

@override
String toString() {
  return 'SubscriptionModel(id: $id, plan: $plan, planName: $planName, startsAt: $startsAt, endsAt: $endsAt, status: $status, pricePaid: $pricePaid, pricePaidFormatted: $pricePaidFormatted, paymentMethod: $paymentMethod, transactionNumber: $transactionNumber, notes: $notes, isActive: $isActive, isExpired: $isExpired, daysRemaining: $daysRemaining, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$SubscriptionModelCopyWith<$Res> implements $SubscriptionModelCopyWith<$Res> {
  factory _$SubscriptionModelCopyWith(_SubscriptionModel value, $Res Function(_SubscriptionModel) _then) = __$SubscriptionModelCopyWithImpl;
@override @useResult
$Res call({
 int id, SubscriptionPlanModel plan, String planName, DateTime startsAt, DateTime endsAt, String status, double pricePaid, String pricePaidFormatted, String paymentMethod, String? transactionNumber, String? notes, bool isActive, bool isExpired, int daysRemaining, DateTime createdAt
});


@override $SubscriptionPlanModelCopyWith<$Res> get plan;

}
/// @nodoc
class __$SubscriptionModelCopyWithImpl<$Res>
    implements _$SubscriptionModelCopyWith<$Res> {
  __$SubscriptionModelCopyWithImpl(this._self, this._then);

  final _SubscriptionModel _self;
  final $Res Function(_SubscriptionModel) _then;

/// Create a copy of SubscriptionModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? plan = null,Object? planName = null,Object? startsAt = null,Object? endsAt = null,Object? status = null,Object? pricePaid = null,Object? pricePaidFormatted = null,Object? paymentMethod = null,Object? transactionNumber = freezed,Object? notes = freezed,Object? isActive = null,Object? isExpired = null,Object? daysRemaining = null,Object? createdAt = null,}) {
  return _then(_SubscriptionModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,plan: null == plan ? _self.plan : plan // ignore: cast_nullable_to_non_nullable
as SubscriptionPlanModel,planName: null == planName ? _self.planName : planName // ignore: cast_nullable_to_non_nullable
as String,startsAt: null == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as DateTime,endsAt: null == endsAt ? _self.endsAt : endsAt // ignore: cast_nullable_to_non_nullable
as DateTime,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,pricePaid: null == pricePaid ? _self.pricePaid : pricePaid // ignore: cast_nullable_to_non_nullable
as double,pricePaidFormatted: null == pricePaidFormatted ? _self.pricePaidFormatted : pricePaidFormatted // ignore: cast_nullable_to_non_nullable
as String,paymentMethod: null == paymentMethod ? _self.paymentMethod : paymentMethod // ignore: cast_nullable_to_non_nullable
as String,transactionNumber: freezed == transactionNumber ? _self.transactionNumber : transactionNumber // ignore: cast_nullable_to_non_nullable
as String?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,isExpired: null == isExpired ? _self.isExpired : isExpired // ignore: cast_nullable_to_non_nullable
as bool,daysRemaining: null == daysRemaining ? _self.daysRemaining : daysRemaining // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

/// Create a copy of SubscriptionModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SubscriptionPlanModelCopyWith<$Res> get plan {
  
  return $SubscriptionPlanModelCopyWith<$Res>(_self.plan, (value) {
    return _then(_self.copyWith(plan: value));
  });
}
}

// dart format on
