// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notifications_details_flow_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NotificationsDetailsFlowState {

/// The alert the flow opened on; the flow starts from the id alone (plan 01 §4.4).
 AlertId get alertId;
/// Create a copy of NotificationsDetailsFlowState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotificationsDetailsFlowStateCopyWith<NotificationsDetailsFlowState> get copyWith => _$NotificationsDetailsFlowStateCopyWithImpl<NotificationsDetailsFlowState>(this as NotificationsDetailsFlowState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as NotificationsDetailsFlowState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationsDetailsFlowState&&(identical(other.alertId, _this.alertId) || other.alertId == _this.alertId));
}


@override
int get hashCode {
  final _this = this as NotificationsDetailsFlowState;
  return Object.hash(runtimeType,_this.alertId);
}

@override
String toString() {
  final _this = this as NotificationsDetailsFlowState;
  return 'NotificationsDetailsFlowState(alertId: ${_this.alertId})';
}


}

/// @nodoc
abstract mixin class $NotificationsDetailsFlowStateCopyWith<$Res>  {
  factory $NotificationsDetailsFlowStateCopyWith(NotificationsDetailsFlowState value, $Res Function(NotificationsDetailsFlowState) _then) = _$NotificationsDetailsFlowStateCopyWithImpl;
@useResult
$Res call({
 AlertId alertId
});




}
/// @nodoc
class _$NotificationsDetailsFlowStateCopyWithImpl<$Res>
    implements $NotificationsDetailsFlowStateCopyWith<$Res> {
  _$NotificationsDetailsFlowStateCopyWithImpl(this._self, this._then);

  final NotificationsDetailsFlowState _self;
  final $Res Function(NotificationsDetailsFlowState) _then;

/// Create a copy of NotificationsDetailsFlowState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? alertId = null,}) {
  return _then(NotificationsDetailsFlowState(
alertId: null == alertId ? _self.alertId : alertId // ignore: cast_nullable_to_non_nullable
as AlertId,
  ));
}

}


/// Adds pattern-matching-related methods to [NotificationsDetailsFlowState].
extension NotificationsDetailsFlowStatePatterns on NotificationsDetailsFlowState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NotificationsDetailsFlowState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NotificationsDetailsFlowState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NotificationsDetailsFlowState value)  $default,){
final _that = this;
switch (_that) {
case _NotificationsDetailsFlowState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NotificationsDetailsFlowState value)?  $default,){
final _that = this;
switch (_that) {
case _NotificationsDetailsFlowState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( AlertId alertId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NotificationsDetailsFlowState() when $default != null:
return $default(_that.alertId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( AlertId alertId)  $default,) {final _that = this;
switch (_that) {
case _NotificationsDetailsFlowState():
return $default(_that.alertId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( AlertId alertId)?  $default,) {final _that = this;
switch (_that) {
case _NotificationsDetailsFlowState() when $default != null:
return $default(_that.alertId);case _:
  return null;

}
}

}

/// @nodoc


class _NotificationsDetailsFlowState implements NotificationsDetailsFlowState {
  const _NotificationsDetailsFlowState({required this.alertId});
  

/// The alert the flow opened on; the flow starts from the id alone (plan 01 §4.4).
@override final  AlertId alertId;

/// Create a copy of NotificationsDetailsFlowState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NotificationsDetailsFlowStateCopyWith<_NotificationsDetailsFlowState> get copyWith => __$NotificationsDetailsFlowStateCopyWithImpl<_NotificationsDetailsFlowState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NotificationsDetailsFlowState&&(identical(other.alertId, alertId) || other.alertId == alertId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,alertId);
}

@override
String toString() {
    return 'NotificationsDetailsFlowState(alertId: $alertId)';
}


}

/// @nodoc
abstract mixin class _$NotificationsDetailsFlowStateCopyWith<$Res> implements $NotificationsDetailsFlowStateCopyWith<$Res> {
  factory _$NotificationsDetailsFlowStateCopyWith(_NotificationsDetailsFlowState value, $Res Function(_NotificationsDetailsFlowState) _then) = __$NotificationsDetailsFlowStateCopyWithImpl;
@override @useResult
$Res call({
 AlertId alertId
});




}
/// @nodoc
class __$NotificationsDetailsFlowStateCopyWithImpl<$Res>
    implements _$NotificationsDetailsFlowStateCopyWith<$Res> {
  __$NotificationsDetailsFlowStateCopyWithImpl(this._self, this._then);

  final _NotificationsDetailsFlowState _self;
  final $Res Function(_NotificationsDetailsFlowState) _then;

/// Create a copy of NotificationsDetailsFlowState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? alertId = null,}) {
  return _then(_NotificationsDetailsFlowState(
alertId: null == alertId ? _self.alertId : alertId // ignore: cast_nullable_to_non_nullable
as AlertId,
  ));
}


}

// dart format on
