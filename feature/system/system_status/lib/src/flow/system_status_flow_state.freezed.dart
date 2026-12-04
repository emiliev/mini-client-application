// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'system_status_flow_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SystemStatusFlowState {

/// The service the flow opened on; the flow starts from the id alone (plan 01 §4.4).
 ServiceId get serviceId;
/// Create a copy of SystemStatusFlowState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SystemStatusFlowStateCopyWith<SystemStatusFlowState> get copyWith => _$SystemStatusFlowStateCopyWithImpl<SystemStatusFlowState>(this as SystemStatusFlowState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SystemStatusFlowState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SystemStatusFlowState&&(identical(other.serviceId, _this.serviceId) || other.serviceId == _this.serviceId));
}


@override
int get hashCode {
  final _this = this as SystemStatusFlowState;
  return Object.hash(runtimeType,_this.serviceId);
}

@override
String toString() {
  final _this = this as SystemStatusFlowState;
  return 'SystemStatusFlowState(serviceId: ${_this.serviceId})';
}


}

/// @nodoc
abstract mixin class $SystemStatusFlowStateCopyWith<$Res>  {
  factory $SystemStatusFlowStateCopyWith(SystemStatusFlowState value, $Res Function(SystemStatusFlowState) _then) = _$SystemStatusFlowStateCopyWithImpl;
@useResult
$Res call({
 ServiceId serviceId
});




}
/// @nodoc
class _$SystemStatusFlowStateCopyWithImpl<$Res>
    implements $SystemStatusFlowStateCopyWith<$Res> {
  _$SystemStatusFlowStateCopyWithImpl(this._self, this._then);

  final SystemStatusFlowState _self;
  final $Res Function(SystemStatusFlowState) _then;

/// Create a copy of SystemStatusFlowState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? serviceId = null,}) {
  return _then(SystemStatusFlowState(
serviceId: null == serviceId ? _self.serviceId : serviceId // ignore: cast_nullable_to_non_nullable
as ServiceId,
  ));
}

}


/// Adds pattern-matching-related methods to [SystemStatusFlowState].
extension SystemStatusFlowStatePatterns on SystemStatusFlowState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SystemStatusFlowState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SystemStatusFlowState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SystemStatusFlowState value)  $default,){
final _that = this;
switch (_that) {
case _SystemStatusFlowState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SystemStatusFlowState value)?  $default,){
final _that = this;
switch (_that) {
case _SystemStatusFlowState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ServiceId serviceId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SystemStatusFlowState() when $default != null:
return $default(_that.serviceId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ServiceId serviceId)  $default,) {final _that = this;
switch (_that) {
case _SystemStatusFlowState():
return $default(_that.serviceId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ServiceId serviceId)?  $default,) {final _that = this;
switch (_that) {
case _SystemStatusFlowState() when $default != null:
return $default(_that.serviceId);case _:
  return null;

}
}

}

/// @nodoc


class _SystemStatusFlowState implements SystemStatusFlowState {
  const _SystemStatusFlowState({required this.serviceId});
  

/// The service the flow opened on; the flow starts from the id alone (plan 01 §4.4).
@override final  ServiceId serviceId;

/// Create a copy of SystemStatusFlowState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SystemStatusFlowStateCopyWith<_SystemStatusFlowState> get copyWith => __$SystemStatusFlowStateCopyWithImpl<_SystemStatusFlowState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SystemStatusFlowState&&(identical(other.serviceId, serviceId) || other.serviceId == serviceId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,serviceId);
}

@override
String toString() {
    return 'SystemStatusFlowState(serviceId: $serviceId)';
}


}

/// @nodoc
abstract mixin class _$SystemStatusFlowStateCopyWith<$Res> implements $SystemStatusFlowStateCopyWith<$Res> {
  factory _$SystemStatusFlowStateCopyWith(_SystemStatusFlowState value, $Res Function(_SystemStatusFlowState) _then) = __$SystemStatusFlowStateCopyWithImpl;
@override @useResult
$Res call({
 ServiceId serviceId
});




}
/// @nodoc
class __$SystemStatusFlowStateCopyWithImpl<$Res>
    implements _$SystemStatusFlowStateCopyWith<$Res> {
  __$SystemStatusFlowStateCopyWithImpl(this._self, this._then);

  final _SystemStatusFlowState _self;
  final $Res Function(_SystemStatusFlowState) _then;

/// Create a copy of SystemStatusFlowState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? serviceId = null,}) {
  return _then(_SystemStatusFlowState(
serviceId: null == serviceId ? _self.serviceId : serviceId // ignore: cast_nullable_to_non_nullable
as ServiceId,
  ));
}


}

// dart format on
