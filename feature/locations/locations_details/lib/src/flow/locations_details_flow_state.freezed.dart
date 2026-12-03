// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'locations_details_flow_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LocationsDetailsFlowState {

/// The location the flow opened on; the flow starts from the id alone (plan 01 §4.4).
 LocationId get locationId;
/// Create a copy of LocationsDetailsFlowState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LocationsDetailsFlowStateCopyWith<LocationsDetailsFlowState> get copyWith => _$LocationsDetailsFlowStateCopyWithImpl<LocationsDetailsFlowState>(this as LocationsDetailsFlowState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as LocationsDetailsFlowState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LocationsDetailsFlowState&&(identical(other.locationId, _this.locationId) || other.locationId == _this.locationId));
}


@override
int get hashCode {
  final _this = this as LocationsDetailsFlowState;
  return Object.hash(runtimeType,_this.locationId);
}

@override
String toString() {
  final _this = this as LocationsDetailsFlowState;
  return 'LocationsDetailsFlowState(locationId: ${_this.locationId})';
}


}

/// @nodoc
abstract mixin class $LocationsDetailsFlowStateCopyWith<$Res>  {
  factory $LocationsDetailsFlowStateCopyWith(LocationsDetailsFlowState value, $Res Function(LocationsDetailsFlowState) _then) = _$LocationsDetailsFlowStateCopyWithImpl;
@useResult
$Res call({
 LocationId locationId
});




}
/// @nodoc
class _$LocationsDetailsFlowStateCopyWithImpl<$Res>
    implements $LocationsDetailsFlowStateCopyWith<$Res> {
  _$LocationsDetailsFlowStateCopyWithImpl(this._self, this._then);

  final LocationsDetailsFlowState _self;
  final $Res Function(LocationsDetailsFlowState) _then;

/// Create a copy of LocationsDetailsFlowState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? locationId = null,}) {
  return _then(LocationsDetailsFlowState(
locationId: null == locationId ? _self.locationId : locationId // ignore: cast_nullable_to_non_nullable
as LocationId,
  ));
}

}


/// Adds pattern-matching-related methods to [LocationsDetailsFlowState].
extension LocationsDetailsFlowStatePatterns on LocationsDetailsFlowState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LocationsDetailsFlowState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LocationsDetailsFlowState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LocationsDetailsFlowState value)  $default,){
final _that = this;
switch (_that) {
case _LocationsDetailsFlowState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LocationsDetailsFlowState value)?  $default,){
final _that = this;
switch (_that) {
case _LocationsDetailsFlowState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( LocationId locationId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LocationsDetailsFlowState() when $default != null:
return $default(_that.locationId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( LocationId locationId)  $default,) {final _that = this;
switch (_that) {
case _LocationsDetailsFlowState():
return $default(_that.locationId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( LocationId locationId)?  $default,) {final _that = this;
switch (_that) {
case _LocationsDetailsFlowState() when $default != null:
return $default(_that.locationId);case _:
  return null;

}
}

}

/// @nodoc


class _LocationsDetailsFlowState implements LocationsDetailsFlowState {
  const _LocationsDetailsFlowState({required this.locationId});
  

/// The location the flow opened on; the flow starts from the id alone (plan 01 §4.4).
@override final  LocationId locationId;

/// Create a copy of LocationsDetailsFlowState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LocationsDetailsFlowStateCopyWith<_LocationsDetailsFlowState> get copyWith => __$LocationsDetailsFlowStateCopyWithImpl<_LocationsDetailsFlowState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LocationsDetailsFlowState&&(identical(other.locationId, locationId) || other.locationId == locationId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,locationId);
}

@override
String toString() {
    return 'LocationsDetailsFlowState(locationId: $locationId)';
}


}

/// @nodoc
abstract mixin class _$LocationsDetailsFlowStateCopyWith<$Res> implements $LocationsDetailsFlowStateCopyWith<$Res> {
  factory _$LocationsDetailsFlowStateCopyWith(_LocationsDetailsFlowState value, $Res Function(_LocationsDetailsFlowState) _then) = __$LocationsDetailsFlowStateCopyWithImpl;
@override @useResult
$Res call({
 LocationId locationId
});




}
/// @nodoc
class __$LocationsDetailsFlowStateCopyWithImpl<$Res>
    implements _$LocationsDetailsFlowStateCopyWith<$Res> {
  __$LocationsDetailsFlowStateCopyWithImpl(this._self, this._then);

  final _LocationsDetailsFlowState _self;
  final $Res Function(_LocationsDetailsFlowState) _then;

/// Create a copy of LocationsDetailsFlowState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? locationId = null,}) {
  return _then(_LocationsDetailsFlowState(
locationId: null == locationId ? _self.locationId : locationId // ignore: cast_nullable_to_non_nullable
as LocationId,
  ));
}


}

// dart format on
