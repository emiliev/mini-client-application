// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'events_participants_flow_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$EventsParticipantsFlowState {

/// The event the flow opened on; the flow starts from the id alone (plan 01 §4.4).
 EventId get eventId;
/// Create a copy of EventsParticipantsFlowState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EventsParticipantsFlowStateCopyWith<EventsParticipantsFlowState> get copyWith => _$EventsParticipantsFlowStateCopyWithImpl<EventsParticipantsFlowState>(this as EventsParticipantsFlowState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as EventsParticipantsFlowState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EventsParticipantsFlowState&&(identical(other.eventId, _this.eventId) || other.eventId == _this.eventId));
}


@override
int get hashCode {
  final _this = this as EventsParticipantsFlowState;
  return Object.hash(runtimeType,_this.eventId);
}

@override
String toString() {
  final _this = this as EventsParticipantsFlowState;
  return 'EventsParticipantsFlowState(eventId: ${_this.eventId})';
}


}

/// @nodoc
abstract mixin class $EventsParticipantsFlowStateCopyWith<$Res>  {
  factory $EventsParticipantsFlowStateCopyWith(EventsParticipantsFlowState value, $Res Function(EventsParticipantsFlowState) _then) = _$EventsParticipantsFlowStateCopyWithImpl;
@useResult
$Res call({
 EventId eventId
});




}
/// @nodoc
class _$EventsParticipantsFlowStateCopyWithImpl<$Res>
    implements $EventsParticipantsFlowStateCopyWith<$Res> {
  _$EventsParticipantsFlowStateCopyWithImpl(this._self, this._then);

  final EventsParticipantsFlowState _self;
  final $Res Function(EventsParticipantsFlowState) _then;

/// Create a copy of EventsParticipantsFlowState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? eventId = null,}) {
  return _then(EventsParticipantsFlowState(
eventId: null == eventId ? _self.eventId : eventId // ignore: cast_nullable_to_non_nullable
as EventId,
  ));
}

}


/// Adds pattern-matching-related methods to [EventsParticipantsFlowState].
extension EventsParticipantsFlowStatePatterns on EventsParticipantsFlowState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EventsParticipantsFlowState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EventsParticipantsFlowState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EventsParticipantsFlowState value)  $default,){
final _that = this;
switch (_that) {
case _EventsParticipantsFlowState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EventsParticipantsFlowState value)?  $default,){
final _that = this;
switch (_that) {
case _EventsParticipantsFlowState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( EventId eventId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EventsParticipantsFlowState() when $default != null:
return $default(_that.eventId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( EventId eventId)  $default,) {final _that = this;
switch (_that) {
case _EventsParticipantsFlowState():
return $default(_that.eventId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( EventId eventId)?  $default,) {final _that = this;
switch (_that) {
case _EventsParticipantsFlowState() when $default != null:
return $default(_that.eventId);case _:
  return null;

}
}

}

/// @nodoc


class _EventsParticipantsFlowState implements EventsParticipantsFlowState {
  const _EventsParticipantsFlowState({required this.eventId});
  

/// The event the flow opened on; the flow starts from the id alone (plan 01 §4.4).
@override final  EventId eventId;

/// Create a copy of EventsParticipantsFlowState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EventsParticipantsFlowStateCopyWith<_EventsParticipantsFlowState> get copyWith => __$EventsParticipantsFlowStateCopyWithImpl<_EventsParticipantsFlowState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EventsParticipantsFlowState&&(identical(other.eventId, eventId) || other.eventId == eventId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,eventId);
}

@override
String toString() {
    return 'EventsParticipantsFlowState(eventId: $eventId)';
}


}

/// @nodoc
abstract mixin class _$EventsParticipantsFlowStateCopyWith<$Res> implements $EventsParticipantsFlowStateCopyWith<$Res> {
  factory _$EventsParticipantsFlowStateCopyWith(_EventsParticipantsFlowState value, $Res Function(_EventsParticipantsFlowState) _then) = __$EventsParticipantsFlowStateCopyWithImpl;
@override @useResult
$Res call({
 EventId eventId
});




}
/// @nodoc
class __$EventsParticipantsFlowStateCopyWithImpl<$Res>
    implements _$EventsParticipantsFlowStateCopyWith<$Res> {
  __$EventsParticipantsFlowStateCopyWithImpl(this._self, this._then);

  final _EventsParticipantsFlowState _self;
  final $Res Function(_EventsParticipantsFlowState) _then;

/// Create a copy of EventsParticipantsFlowState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? eventId = null,}) {
  return _then(_EventsParticipantsFlowState(
eventId: null == eventId ? _self.eventId : eventId // ignore: cast_nullable_to_non_nullable
as EventId,
  ));
}


}

// dart format on
