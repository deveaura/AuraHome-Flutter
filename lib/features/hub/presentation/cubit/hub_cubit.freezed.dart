// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'hub_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$HubState {

 int get pageIndex; HubWeatherState get weatherState; bool get shouldAnimateToPage;
/// Create a copy of HubState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HubStateCopyWith<HubState> get copyWith => _$HubStateCopyWithImpl<HubState>(this as HubState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HubState&&(identical(other.pageIndex, pageIndex) || other.pageIndex == pageIndex)&&(identical(other.weatherState, weatherState) || other.weatherState == weatherState)&&(identical(other.shouldAnimateToPage, shouldAnimateToPage) || other.shouldAnimateToPage == shouldAnimateToPage));
}


@override
int get hashCode => Object.hash(runtimeType,pageIndex,weatherState,shouldAnimateToPage);

@override
String toString() {
  return 'HubState(pageIndex: $pageIndex, weatherState: $weatherState, shouldAnimateToPage: $shouldAnimateToPage)';
}


}

/// @nodoc
abstract mixin class $HubStateCopyWith<$Res>  {
  factory $HubStateCopyWith(HubState value, $Res Function(HubState) _then) = _$HubStateCopyWithImpl;
@useResult
$Res call({
 int pageIndex, HubWeatherState weatherState, bool shouldAnimateToPage
});


$HubWeatherStateCopyWith<$Res> get weatherState;

}
/// @nodoc
class _$HubStateCopyWithImpl<$Res>
    implements $HubStateCopyWith<$Res> {
  _$HubStateCopyWithImpl(this._self, this._then);

  final HubState _self;
  final $Res Function(HubState) _then;

/// Create a copy of HubState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? pageIndex = null,Object? weatherState = null,Object? shouldAnimateToPage = null,}) {
  return _then(_self.copyWith(
pageIndex: null == pageIndex ? _self.pageIndex : pageIndex // ignore: cast_nullable_to_non_nullable
as int,weatherState: null == weatherState ? _self.weatherState : weatherState // ignore: cast_nullable_to_non_nullable
as HubWeatherState,shouldAnimateToPage: null == shouldAnimateToPage ? _self.shouldAnimateToPage : shouldAnimateToPage // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of HubState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HubWeatherStateCopyWith<$Res> get weatherState {
  
  return $HubWeatherStateCopyWith<$Res>(_self.weatherState, (value) {
    return _then(_self.copyWith(weatherState: value));
  });
}
}


/// Adds pattern-matching-related methods to [HubState].
extension HubStatePatterns on HubState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HubState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HubState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HubState value)  $default,){
final _that = this;
switch (_that) {
case _HubState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HubState value)?  $default,){
final _that = this;
switch (_that) {
case _HubState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int pageIndex,  HubWeatherState weatherState,  bool shouldAnimateToPage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HubState() when $default != null:
return $default(_that.pageIndex,_that.weatherState,_that.shouldAnimateToPage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int pageIndex,  HubWeatherState weatherState,  bool shouldAnimateToPage)  $default,) {final _that = this;
switch (_that) {
case _HubState():
return $default(_that.pageIndex,_that.weatherState,_that.shouldAnimateToPage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int pageIndex,  HubWeatherState weatherState,  bool shouldAnimateToPage)?  $default,) {final _that = this;
switch (_that) {
case _HubState() when $default != null:
return $default(_that.pageIndex,_that.weatherState,_that.shouldAnimateToPage);case _:
  return null;

}
}

}

/// @nodoc


class _HubState implements HubState {
  const _HubState({this.pageIndex = 0, this.weatherState = const HubWeatherState.initial(), this.shouldAnimateToPage = false});
  

@override@JsonKey() final  int pageIndex;
@override@JsonKey() final  HubWeatherState weatherState;
@override@JsonKey() final  bool shouldAnimateToPage;

/// Create a copy of HubState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HubStateCopyWith<_HubState> get copyWith => __$HubStateCopyWithImpl<_HubState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HubState&&(identical(other.pageIndex, pageIndex) || other.pageIndex == pageIndex)&&(identical(other.weatherState, weatherState) || other.weatherState == weatherState)&&(identical(other.shouldAnimateToPage, shouldAnimateToPage) || other.shouldAnimateToPage == shouldAnimateToPage));
}


@override
int get hashCode => Object.hash(runtimeType,pageIndex,weatherState,shouldAnimateToPage);

@override
String toString() {
  return 'HubState(pageIndex: $pageIndex, weatherState: $weatherState, shouldAnimateToPage: $shouldAnimateToPage)';
}


}

/// @nodoc
abstract mixin class _$HubStateCopyWith<$Res> implements $HubStateCopyWith<$Res> {
  factory _$HubStateCopyWith(_HubState value, $Res Function(_HubState) _then) = __$HubStateCopyWithImpl;
@override @useResult
$Res call({
 int pageIndex, HubWeatherState weatherState, bool shouldAnimateToPage
});


@override $HubWeatherStateCopyWith<$Res> get weatherState;

}
/// @nodoc
class __$HubStateCopyWithImpl<$Res>
    implements _$HubStateCopyWith<$Res> {
  __$HubStateCopyWithImpl(this._self, this._then);

  final _HubState _self;
  final $Res Function(_HubState) _then;

/// Create a copy of HubState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? pageIndex = null,Object? weatherState = null,Object? shouldAnimateToPage = null,}) {
  return _then(_HubState(
pageIndex: null == pageIndex ? _self.pageIndex : pageIndex // ignore: cast_nullable_to_non_nullable
as int,weatherState: null == weatherState ? _self.weatherState : weatherState // ignore: cast_nullable_to_non_nullable
as HubWeatherState,shouldAnimateToPage: null == shouldAnimateToPage ? _self.shouldAnimateToPage : shouldAnimateToPage // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of HubState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HubWeatherStateCopyWith<$Res> get weatherState {
  
  return $HubWeatherStateCopyWith<$Res>(_self.weatherState, (value) {
    return _then(_self.copyWith(weatherState: value));
  });
}
}

/// @nodoc
mixin _$HubWeatherState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HubWeatherState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'HubWeatherState()';
}


}

/// @nodoc
class $HubWeatherStateCopyWith<$Res>  {
$HubWeatherStateCopyWith(HubWeatherState _, $Res Function(HubWeatherState) __);
}


/// Adds pattern-matching-related methods to [HubWeatherState].
extension HubWeatherStatePatterns on HubWeatherState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _WeatherInitial value)?  initial,TResult Function( _WeatherLoading value)?  loading,TResult Function( _WeatherLoaded value)?  loaded,TResult Function( _WeatherError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WeatherInitial() when initial != null:
return initial(_that);case _WeatherLoading() when loading != null:
return loading(_that);case _WeatherLoaded() when loaded != null:
return loaded(_that);case _WeatherError() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _WeatherInitial value)  initial,required TResult Function( _WeatherLoading value)  loading,required TResult Function( _WeatherLoaded value)  loaded,required TResult Function( _WeatherError value)  error,}){
final _that = this;
switch (_that) {
case _WeatherInitial():
return initial(_that);case _WeatherLoading():
return loading(_that);case _WeatherLoaded():
return loaded(_that);case _WeatherError():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _WeatherInitial value)?  initial,TResult? Function( _WeatherLoading value)?  loading,TResult? Function( _WeatherLoaded value)?  loaded,TResult? Function( _WeatherError value)?  error,}){
final _that = this;
switch (_that) {
case _WeatherInitial() when initial != null:
return initial(_that);case _WeatherLoading() when loading != null:
return loading(_that);case _WeatherLoaded() when loaded != null:
return loaded(_that);case _WeatherError() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( WeatherSummary weather)?  loaded,TResult Function( Failure failure)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WeatherInitial() when initial != null:
return initial();case _WeatherLoading() when loading != null:
return loading();case _WeatherLoaded() when loaded != null:
return loaded(_that.weather);case _WeatherError() when error != null:
return error(_that.failure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( WeatherSummary weather)  loaded,required TResult Function( Failure failure)  error,}) {final _that = this;
switch (_that) {
case _WeatherInitial():
return initial();case _WeatherLoading():
return loading();case _WeatherLoaded():
return loaded(_that.weather);case _WeatherError():
return error(_that.failure);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( WeatherSummary weather)?  loaded,TResult? Function( Failure failure)?  error,}) {final _that = this;
switch (_that) {
case _WeatherInitial() when initial != null:
return initial();case _WeatherLoading() when loading != null:
return loading();case _WeatherLoaded() when loaded != null:
return loaded(_that.weather);case _WeatherError() when error != null:
return error(_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class _WeatherInitial implements HubWeatherState {
  const _WeatherInitial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WeatherInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'HubWeatherState.initial()';
}


}




/// @nodoc


class _WeatherLoading implements HubWeatherState {
  const _WeatherLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WeatherLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'HubWeatherState.loading()';
}


}




/// @nodoc


class _WeatherLoaded implements HubWeatherState {
  const _WeatherLoaded(this.weather);
  

 final  WeatherSummary weather;

/// Create a copy of HubWeatherState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WeatherLoadedCopyWith<_WeatherLoaded> get copyWith => __$WeatherLoadedCopyWithImpl<_WeatherLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WeatherLoaded&&(identical(other.weather, weather) || other.weather == weather));
}


@override
int get hashCode => Object.hash(runtimeType,weather);

@override
String toString() {
  return 'HubWeatherState.loaded(weather: $weather)';
}


}

/// @nodoc
abstract mixin class _$WeatherLoadedCopyWith<$Res> implements $HubWeatherStateCopyWith<$Res> {
  factory _$WeatherLoadedCopyWith(_WeatherLoaded value, $Res Function(_WeatherLoaded) _then) = __$WeatherLoadedCopyWithImpl;
@useResult
$Res call({
 WeatherSummary weather
});


$WeatherSummaryCopyWith<$Res> get weather;

}
/// @nodoc
class __$WeatherLoadedCopyWithImpl<$Res>
    implements _$WeatherLoadedCopyWith<$Res> {
  __$WeatherLoadedCopyWithImpl(this._self, this._then);

  final _WeatherLoaded _self;
  final $Res Function(_WeatherLoaded) _then;

/// Create a copy of HubWeatherState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? weather = null,}) {
  return _then(_WeatherLoaded(
null == weather ? _self.weather : weather // ignore: cast_nullable_to_non_nullable
as WeatherSummary,
  ));
}

/// Create a copy of HubWeatherState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WeatherSummaryCopyWith<$Res> get weather {
  
  return $WeatherSummaryCopyWith<$Res>(_self.weather, (value) {
    return _then(_self.copyWith(weather: value));
  });
}
}

/// @nodoc


class _WeatherError implements HubWeatherState {
  const _WeatherError(this.failure);
  

 final  Failure failure;

/// Create a copy of HubWeatherState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WeatherErrorCopyWith<_WeatherError> get copyWith => __$WeatherErrorCopyWithImpl<_WeatherError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WeatherError&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode => Object.hash(runtimeType,failure);

@override
String toString() {
  return 'HubWeatherState.error(failure: $failure)';
}


}

/// @nodoc
abstract mixin class _$WeatherErrorCopyWith<$Res> implements $HubWeatherStateCopyWith<$Res> {
  factory _$WeatherErrorCopyWith(_WeatherError value, $Res Function(_WeatherError) _then) = __$WeatherErrorCopyWithImpl;
@useResult
$Res call({
 Failure failure
});




}
/// @nodoc
class __$WeatherErrorCopyWithImpl<$Res>
    implements _$WeatherErrorCopyWith<$Res> {
  __$WeatherErrorCopyWithImpl(this._self, this._then);

  final _WeatherError _self;
  final $Res Function(_WeatherError) _then;

/// Create a copy of HubWeatherState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(_WeatherError(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}


}

// dart format on
