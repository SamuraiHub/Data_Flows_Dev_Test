// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'home_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$HomeState {

 UserDataModel? get userData; List<NewServicesModel>? get newServices; List<TrendingServicesModel>? get trendingServices; String? get error; ApiState? get statusState;
/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomeStateCopyWith<HomeState> get copyWith => _$HomeStateCopyWithImpl<HomeState>(this as HomeState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeState&&(identical(other.userData, userData) || other.userData == userData)&&const DeepCollectionEquality().equals(other.newServices, newServices)&&const DeepCollectionEquality().equals(other.trendingServices, trendingServices)&&(identical(other.error, error) || other.error == error)&&(identical(other.statusState, statusState) || other.statusState == statusState));
}


@override
int get hashCode => Object.hash(runtimeType,userData,const DeepCollectionEquality().hash(newServices),const DeepCollectionEquality().hash(trendingServices),error,statusState);

@override
String toString() {
  return 'HomeState(userData: $userData, newServices: $newServices, trendingServices: $trendingServices, error: $error, statusState: $statusState)';
}


}

/// @nodoc
abstract mixin class $HomeStateCopyWith<$Res>  {
  factory $HomeStateCopyWith(HomeState value, $Res Function(HomeState) _then) = _$HomeStateCopyWithImpl;
@useResult
$Res call({
 UserDataModel? userData, List<NewServicesModel>? newServices, List<TrendingServicesModel>? trendingServices, String? error, ApiState? statusState
});




}
/// @nodoc
class _$HomeStateCopyWithImpl<$Res>
    implements $HomeStateCopyWith<$Res> {
  _$HomeStateCopyWithImpl(this._self, this._then);

  final HomeState _self;
  final $Res Function(HomeState) _then;

/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? userData = freezed,Object? newServices = freezed,Object? trendingServices = freezed,Object? error = freezed,Object? statusState = freezed,}) {
  return _then(_self.copyWith(
userData: freezed == userData ? _self.userData : userData // ignore: cast_nullable_to_non_nullable
as UserDataModel?,newServices: freezed == newServices ? _self.newServices : newServices // ignore: cast_nullable_to_non_nullable
as List<NewServicesModel>?,trendingServices: freezed == trendingServices ? _self.trendingServices : trendingServices // ignore: cast_nullable_to_non_nullable
as List<TrendingServicesModel>?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,statusState: freezed == statusState ? _self.statusState : statusState // ignore: cast_nullable_to_non_nullable
as ApiState?,
  ));
}

}


/// Adds pattern-matching-related methods to [HomeState].
extension HomeStatePatterns on HomeState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HomeState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HomeState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HomeState value)  $default,){
final _that = this;
switch (_that) {
case _HomeState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HomeState value)?  $default,){
final _that = this;
switch (_that) {
case _HomeState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( UserDataModel? userData,  List<NewServicesModel>? newServices,  List<TrendingServicesModel>? trendingServices,  String? error,  ApiState? statusState)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HomeState() when $default != null:
return $default(_that.userData,_that.newServices,_that.trendingServices,_that.error,_that.statusState);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( UserDataModel? userData,  List<NewServicesModel>? newServices,  List<TrendingServicesModel>? trendingServices,  String? error,  ApiState? statusState)  $default,) {final _that = this;
switch (_that) {
case _HomeState():
return $default(_that.userData,_that.newServices,_that.trendingServices,_that.error,_that.statusState);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( UserDataModel? userData,  List<NewServicesModel>? newServices,  List<TrendingServicesModel>? trendingServices,  String? error,  ApiState? statusState)?  $default,) {final _that = this;
switch (_that) {
case _HomeState() when $default != null:
return $default(_that.userData,_that.newServices,_that.trendingServices,_that.error,_that.statusState);case _:
  return null;

}
}

}

/// @nodoc


class _HomeState implements HomeState {
  const _HomeState({this.userData, final  List<NewServicesModel>? newServices, final  List<TrendingServicesModel>? trendingServices, this.error, this.statusState}): _newServices = newServices,_trendingServices = trendingServices;
  

@override final  UserDataModel? userData;
 final  List<NewServicesModel>? _newServices;
@override List<NewServicesModel>? get newServices {
  final value = _newServices;
  if (value == null) return null;
  if (_newServices is EqualUnmodifiableListView) return _newServices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<TrendingServicesModel>? _trendingServices;
@override List<TrendingServicesModel>? get trendingServices {
  final value = _trendingServices;
  if (value == null) return null;
  if (_trendingServices is EqualUnmodifiableListView) return _trendingServices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String? error;
@override final  ApiState? statusState;

/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HomeStateCopyWith<_HomeState> get copyWith => __$HomeStateCopyWithImpl<_HomeState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HomeState&&(identical(other.userData, userData) || other.userData == userData)&&const DeepCollectionEquality().equals(other._newServices, _newServices)&&const DeepCollectionEquality().equals(other._trendingServices, _trendingServices)&&(identical(other.error, error) || other.error == error)&&(identical(other.statusState, statusState) || other.statusState == statusState));
}


@override
int get hashCode => Object.hash(runtimeType,userData,const DeepCollectionEquality().hash(_newServices),const DeepCollectionEquality().hash(_trendingServices),error,statusState);

@override
String toString() {
  return 'HomeState(userData: $userData, newServices: $newServices, trendingServices: $trendingServices, error: $error, statusState: $statusState)';
}


}

/// @nodoc
abstract mixin class _$HomeStateCopyWith<$Res> implements $HomeStateCopyWith<$Res> {
  factory _$HomeStateCopyWith(_HomeState value, $Res Function(_HomeState) _then) = __$HomeStateCopyWithImpl;
@override @useResult
$Res call({
 UserDataModel? userData, List<NewServicesModel>? newServices, List<TrendingServicesModel>? trendingServices, String? error, ApiState? statusState
});




}
/// @nodoc
class __$HomeStateCopyWithImpl<$Res>
    implements _$HomeStateCopyWith<$Res> {
  __$HomeStateCopyWithImpl(this._self, this._then);

  final _HomeState _self;
  final $Res Function(_HomeState) _then;

/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? userData = freezed,Object? newServices = freezed,Object? trendingServices = freezed,Object? error = freezed,Object? statusState = freezed,}) {
  return _then(_HomeState(
userData: freezed == userData ? _self.userData : userData // ignore: cast_nullable_to_non_nullable
as UserDataModel?,newServices: freezed == newServices ? _self._newServices : newServices // ignore: cast_nullable_to_non_nullable
as List<NewServicesModel>?,trendingServices: freezed == trendingServices ? _self._trendingServices : trendingServices // ignore: cast_nullable_to_non_nullable
as List<TrendingServicesModel>?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,statusState: freezed == statusState ? _self.statusState : statusState // ignore: cast_nullable_to_non_nullable
as ApiState?,
  ));
}


}

// dart format on
