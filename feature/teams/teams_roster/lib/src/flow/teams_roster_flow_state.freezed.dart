// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'teams_roster_flow_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TeamsRosterFlowState {

/// The team the flow opened on; the flow starts from the id alone (plan 01 §4.4).
 TeamId get teamId;
/// Create a copy of TeamsRosterFlowState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TeamsRosterFlowStateCopyWith<TeamsRosterFlowState> get copyWith => _$TeamsRosterFlowStateCopyWithImpl<TeamsRosterFlowState>(this as TeamsRosterFlowState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as TeamsRosterFlowState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TeamsRosterFlowState&&(identical(other.teamId, _this.teamId) || other.teamId == _this.teamId));
}


@override
int get hashCode {
  final _this = this as TeamsRosterFlowState;
  return Object.hash(runtimeType,_this.teamId);
}

@override
String toString() {
  final _this = this as TeamsRosterFlowState;
  return 'TeamsRosterFlowState(teamId: ${_this.teamId})';
}


}

/// @nodoc
abstract mixin class $TeamsRosterFlowStateCopyWith<$Res>  {
  factory $TeamsRosterFlowStateCopyWith(TeamsRosterFlowState value, $Res Function(TeamsRosterFlowState) _then) = _$TeamsRosterFlowStateCopyWithImpl;
@useResult
$Res call({
 TeamId teamId
});




}
/// @nodoc
class _$TeamsRosterFlowStateCopyWithImpl<$Res>
    implements $TeamsRosterFlowStateCopyWith<$Res> {
  _$TeamsRosterFlowStateCopyWithImpl(this._self, this._then);

  final TeamsRosterFlowState _self;
  final $Res Function(TeamsRosterFlowState) _then;

/// Create a copy of TeamsRosterFlowState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? teamId = null,}) {
  return _then(TeamsRosterFlowState(
teamId: null == teamId ? _self.teamId : teamId // ignore: cast_nullable_to_non_nullable
as TeamId,
  ));
}

}


/// Adds pattern-matching-related methods to [TeamsRosterFlowState].
extension TeamsRosterFlowStatePatterns on TeamsRosterFlowState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TeamsRosterFlowState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TeamsRosterFlowState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TeamsRosterFlowState value)  $default,){
final _that = this;
switch (_that) {
case _TeamsRosterFlowState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TeamsRosterFlowState value)?  $default,){
final _that = this;
switch (_that) {
case _TeamsRosterFlowState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( TeamId teamId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TeamsRosterFlowState() when $default != null:
return $default(_that.teamId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( TeamId teamId)  $default,) {final _that = this;
switch (_that) {
case _TeamsRosterFlowState():
return $default(_that.teamId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( TeamId teamId)?  $default,) {final _that = this;
switch (_that) {
case _TeamsRosterFlowState() when $default != null:
return $default(_that.teamId);case _:
  return null;

}
}

}

/// @nodoc


class _TeamsRosterFlowState implements TeamsRosterFlowState {
  const _TeamsRosterFlowState({required this.teamId});
  

/// The team the flow opened on; the flow starts from the id alone (plan 01 §4.4).
@override final  TeamId teamId;

/// Create a copy of TeamsRosterFlowState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TeamsRosterFlowStateCopyWith<_TeamsRosterFlowState> get copyWith => __$TeamsRosterFlowStateCopyWithImpl<_TeamsRosterFlowState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TeamsRosterFlowState&&(identical(other.teamId, teamId) || other.teamId == teamId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,teamId);
}

@override
String toString() {
    return 'TeamsRosterFlowState(teamId: $teamId)';
}


}

/// @nodoc
abstract mixin class _$TeamsRosterFlowStateCopyWith<$Res> implements $TeamsRosterFlowStateCopyWith<$Res> {
  factory _$TeamsRosterFlowStateCopyWith(_TeamsRosterFlowState value, $Res Function(_TeamsRosterFlowState) _then) = __$TeamsRosterFlowStateCopyWithImpl;
@override @useResult
$Res call({
 TeamId teamId
});




}
/// @nodoc
class __$TeamsRosterFlowStateCopyWithImpl<$Res>
    implements _$TeamsRosterFlowStateCopyWith<$Res> {
  __$TeamsRosterFlowStateCopyWithImpl(this._self, this._then);

  final _TeamsRosterFlowState _self;
  final $Res Function(_TeamsRosterFlowState) _then;

/// Create a copy of TeamsRosterFlowState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? teamId = null,}) {
  return _then(_TeamsRosterFlowState(
teamId: null == teamId ? _self.teamId : teamId // ignore: cast_nullable_to_non_nullable
as TeamId,
  ));
}


}

// dart format on
