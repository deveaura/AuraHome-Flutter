// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'firebase_topics_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$FirebaseTopicsState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FirebaseTopicsState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'FirebaseTopicsState()';
}


}

/// @nodoc
class $FirebaseTopicsStateCopyWith<$Res>  {
$FirebaseTopicsStateCopyWith(FirebaseTopicsState _, $Res Function(FirebaseTopicsState) __);
}


/// Adds pattern-matching-related methods to [FirebaseTopicsState].
extension FirebaseTopicsStatePatterns on FirebaseTopicsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Initial value)?  initial,TResult Function( _Loading value)?  loading,TResult Function( _Loaded value)?  loaded,TResult Function( _Subscribing value)?  subscribing,TResult Function( _SubscribeSuccess value)?  subscribeSuccess,TResult Function( _Unsubscribing value)?  unsubscribing,TResult Function( _UnsubscribeSuccess value)?  unsubscribeSuccess,TResult Function( _DeletingAll value)?  deletingAll,TResult Function( _DeleteAllSuccess value)?  deleteAllSuccess,TResult Function( _TopicAlreadyExists value)?  topicAlreadyExists,TResult Function( _Error value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Loading() when loading != null:
return loading(_that);case _Loaded() when loaded != null:
return loaded(_that);case _Subscribing() when subscribing != null:
return subscribing(_that);case _SubscribeSuccess() when subscribeSuccess != null:
return subscribeSuccess(_that);case _Unsubscribing() when unsubscribing != null:
return unsubscribing(_that);case _UnsubscribeSuccess() when unsubscribeSuccess != null:
return unsubscribeSuccess(_that);case _DeletingAll() when deletingAll != null:
return deletingAll(_that);case _DeleteAllSuccess() when deleteAllSuccess != null:
return deleteAllSuccess(_that);case _TopicAlreadyExists() when topicAlreadyExists != null:
return topicAlreadyExists(_that);case _Error() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Initial value)  initial,required TResult Function( _Loading value)  loading,required TResult Function( _Loaded value)  loaded,required TResult Function( _Subscribing value)  subscribing,required TResult Function( _SubscribeSuccess value)  subscribeSuccess,required TResult Function( _Unsubscribing value)  unsubscribing,required TResult Function( _UnsubscribeSuccess value)  unsubscribeSuccess,required TResult Function( _DeletingAll value)  deletingAll,required TResult Function( _DeleteAllSuccess value)  deleteAllSuccess,required TResult Function( _TopicAlreadyExists value)  topicAlreadyExists,required TResult Function( _Error value)  error,}){
final _that = this;
switch (_that) {
case _Initial():
return initial(_that);case _Loading():
return loading(_that);case _Loaded():
return loaded(_that);case _Subscribing():
return subscribing(_that);case _SubscribeSuccess():
return subscribeSuccess(_that);case _Unsubscribing():
return unsubscribing(_that);case _UnsubscribeSuccess():
return unsubscribeSuccess(_that);case _DeletingAll():
return deletingAll(_that);case _DeleteAllSuccess():
return deleteAllSuccess(_that);case _TopicAlreadyExists():
return topicAlreadyExists(_that);case _Error():
return error(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Initial value)?  initial,TResult? Function( _Loading value)?  loading,TResult? Function( _Loaded value)?  loaded,TResult? Function( _Subscribing value)?  subscribing,TResult? Function( _SubscribeSuccess value)?  subscribeSuccess,TResult? Function( _Unsubscribing value)?  unsubscribing,TResult? Function( _UnsubscribeSuccess value)?  unsubscribeSuccess,TResult? Function( _DeletingAll value)?  deletingAll,TResult? Function( _DeleteAllSuccess value)?  deleteAllSuccess,TResult? Function( _TopicAlreadyExists value)?  topicAlreadyExists,TResult? Function( _Error value)?  error,}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Loading() when loading != null:
return loading(_that);case _Loaded() when loaded != null:
return loaded(_that);case _Subscribing() when subscribing != null:
return subscribing(_that);case _SubscribeSuccess() when subscribeSuccess != null:
return subscribeSuccess(_that);case _Unsubscribing() when unsubscribing != null:
return unsubscribing(_that);case _UnsubscribeSuccess() when unsubscribeSuccess != null:
return unsubscribeSuccess(_that);case _DeletingAll() when deletingAll != null:
return deletingAll(_that);case _DeleteAllSuccess() when deleteAllSuccess != null:
return deleteAllSuccess(_that);case _TopicAlreadyExists() when topicAlreadyExists != null:
return topicAlreadyExists(_that);case _Error() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( List<FirebaseTopicRow> topics)?  loaded,TResult Function()?  subscribing,TResult Function()?  subscribeSuccess,TResult Function()?  unsubscribing,TResult Function()?  unsubscribeSuccess,TResult Function()?  deletingAll,TResult Function()?  deleteAllSuccess,TResult Function()?  topicAlreadyExists,TResult Function( String message)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _Loading() when loading != null:
return loading();case _Loaded() when loaded != null:
return loaded(_that.topics);case _Subscribing() when subscribing != null:
return subscribing();case _SubscribeSuccess() when subscribeSuccess != null:
return subscribeSuccess();case _Unsubscribing() when unsubscribing != null:
return unsubscribing();case _UnsubscribeSuccess() when unsubscribeSuccess != null:
return unsubscribeSuccess();case _DeletingAll() when deletingAll != null:
return deletingAll();case _DeleteAllSuccess() when deleteAllSuccess != null:
return deleteAllSuccess();case _TopicAlreadyExists() when topicAlreadyExists != null:
return topicAlreadyExists();case _Error() when error != null:
return error(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( List<FirebaseTopicRow> topics)  loaded,required TResult Function()  subscribing,required TResult Function()  subscribeSuccess,required TResult Function()  unsubscribing,required TResult Function()  unsubscribeSuccess,required TResult Function()  deletingAll,required TResult Function()  deleteAllSuccess,required TResult Function()  topicAlreadyExists,required TResult Function( String message)  error,}) {final _that = this;
switch (_that) {
case _Initial():
return initial();case _Loading():
return loading();case _Loaded():
return loaded(_that.topics);case _Subscribing():
return subscribing();case _SubscribeSuccess():
return subscribeSuccess();case _Unsubscribing():
return unsubscribing();case _UnsubscribeSuccess():
return unsubscribeSuccess();case _DeletingAll():
return deletingAll();case _DeleteAllSuccess():
return deleteAllSuccess();case _TopicAlreadyExists():
return topicAlreadyExists();case _Error():
return error(_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( List<FirebaseTopicRow> topics)?  loaded,TResult? Function()?  subscribing,TResult? Function()?  subscribeSuccess,TResult? Function()?  unsubscribing,TResult? Function()?  unsubscribeSuccess,TResult? Function()?  deletingAll,TResult? Function()?  deleteAllSuccess,TResult? Function()?  topicAlreadyExists,TResult? Function( String message)?  error,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _Loading() when loading != null:
return loading();case _Loaded() when loaded != null:
return loaded(_that.topics);case _Subscribing() when subscribing != null:
return subscribing();case _SubscribeSuccess() when subscribeSuccess != null:
return subscribeSuccess();case _Unsubscribing() when unsubscribing != null:
return unsubscribing();case _UnsubscribeSuccess() when unsubscribeSuccess != null:
return unsubscribeSuccess();case _DeletingAll() when deletingAll != null:
return deletingAll();case _DeleteAllSuccess() when deleteAllSuccess != null:
return deleteAllSuccess();case _TopicAlreadyExists() when topicAlreadyExists != null:
return topicAlreadyExists();case _Error() when error != null:
return error(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements FirebaseTopicsState {
  const _Initial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'FirebaseTopicsState.initial()';
}


}




/// @nodoc


class _Loading implements FirebaseTopicsState {
  const _Loading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Loading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'FirebaseTopicsState.loading()';
}


}




/// @nodoc


class _Loaded implements FirebaseTopicsState {
  const _Loaded(final  List<FirebaseTopicRow> topics): _topics = topics;
  

 final  List<FirebaseTopicRow> _topics;
 List<FirebaseTopicRow> get topics {
  if (_topics is EqualUnmodifiableListView) return _topics;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_topics);
}


/// Create a copy of FirebaseTopicsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoadedCopyWith<_Loaded> get copyWith => __$LoadedCopyWithImpl<_Loaded>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Loaded&&const DeepCollectionEquality().equals(other._topics, _topics));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_topics));

@override
String toString() {
  return 'FirebaseTopicsState.loaded(topics: $topics)';
}


}

/// @nodoc
abstract mixin class _$LoadedCopyWith<$Res> implements $FirebaseTopicsStateCopyWith<$Res> {
  factory _$LoadedCopyWith(_Loaded value, $Res Function(_Loaded) _then) = __$LoadedCopyWithImpl;
@useResult
$Res call({
 List<FirebaseTopicRow> topics
});




}
/// @nodoc
class __$LoadedCopyWithImpl<$Res>
    implements _$LoadedCopyWith<$Res> {
  __$LoadedCopyWithImpl(this._self, this._then);

  final _Loaded _self;
  final $Res Function(_Loaded) _then;

/// Create a copy of FirebaseTopicsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? topics = null,}) {
  return _then(_Loaded(
null == topics ? _self._topics : topics // ignore: cast_nullable_to_non_nullable
as List<FirebaseTopicRow>,
  ));
}


}

/// @nodoc


class _Subscribing implements FirebaseTopicsState {
  const _Subscribing();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Subscribing);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'FirebaseTopicsState.subscribing()';
}


}




/// @nodoc


class _SubscribeSuccess implements FirebaseTopicsState {
  const _SubscribeSuccess();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SubscribeSuccess);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'FirebaseTopicsState.subscribeSuccess()';
}


}




/// @nodoc


class _Unsubscribing implements FirebaseTopicsState {
  const _Unsubscribing();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Unsubscribing);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'FirebaseTopicsState.unsubscribing()';
}


}




/// @nodoc


class _UnsubscribeSuccess implements FirebaseTopicsState {
  const _UnsubscribeSuccess();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UnsubscribeSuccess);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'FirebaseTopicsState.unsubscribeSuccess()';
}


}




/// @nodoc


class _DeletingAll implements FirebaseTopicsState {
  const _DeletingAll();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeletingAll);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'FirebaseTopicsState.deletingAll()';
}


}




/// @nodoc


class _DeleteAllSuccess implements FirebaseTopicsState {
  const _DeleteAllSuccess();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeleteAllSuccess);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'FirebaseTopicsState.deleteAllSuccess()';
}


}




/// @nodoc


class _TopicAlreadyExists implements FirebaseTopicsState {
  const _TopicAlreadyExists();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TopicAlreadyExists);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'FirebaseTopicsState.topicAlreadyExists()';
}


}




/// @nodoc


class _Error implements FirebaseTopicsState {
  const _Error(this.message);
  

 final  String message;

/// Create a copy of FirebaseTopicsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ErrorCopyWith<_Error> get copyWith => __$ErrorCopyWithImpl<_Error>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Error&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'FirebaseTopicsState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class _$ErrorCopyWith<$Res> implements $FirebaseTopicsStateCopyWith<$Res> {
  factory _$ErrorCopyWith(_Error value, $Res Function(_Error) _then) = __$ErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$ErrorCopyWithImpl<$Res>
    implements _$ErrorCopyWith<$Res> {
  __$ErrorCopyWithImpl(this._self, this._then);

  final _Error _self;
  final $Res Function(_Error) _then;

/// Create a copy of FirebaseTopicsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_Error(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
