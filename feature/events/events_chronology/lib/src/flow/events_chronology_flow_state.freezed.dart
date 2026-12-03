// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'events_chronology_flow_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$EventsChronologyFlowState {

/// The event whose preview is open: the summary the list loaded, so
/// the preview needs no second request and the repository stays stateless.
 Event? get preview;
/// Create a copy of EventsChronologyFlowState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EventsChronologyFlowStateCopyWith<EventsChronologyFlowState> get copyWith => _$EventsChronologyFlowStateCopyWithImpl<EventsChronologyFlowState>(this as EventsChronologyFlowState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as EventsChronologyFlowState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EventsChronologyFlowState&&(identical(other.preview, _this.preview) || other.preview == _this.preview));
}


@override
int get hashCode {
  final _this = this as EventsChronologyFlowState;
  return Object.hash(runtimeType,_this.preview);
}

@override
String toString() {
  final _this = this as EventsChronologyFlowState;
  return 'EventsChronologyFlowState(preview: ${_this.preview})';
}


}

/// @nodoc
abstract mixin class $EventsChronologyFlowStateCopyWith<$Res>  {
  factory $EventsChronologyFlowStateCopyWith(EventsChronologyFlowState value, $Res Function(EventsChronologyFlowState) _then) = _$EventsChronologyFlowStateCopyWithImpl;
@useResult
$Res call({
 Event? preview
});


$EventCopyWith<$Res>? get preview;

}
/// @nodoc
class _$EventsChronologyFlowStateCopyWithImpl<$Res>
    implements $EventsChronologyFlowStateCopyWith<$Res> {
  _$EventsChronologyFlowStateCopyWithImpl(this._self, this._then);

  final EventsChronologyFlowState _self;
  final $Res Function(EventsChronologyFlowState) _then;

/// Create a copy of EventsChronologyFlowState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? preview = freezed,}) {
  return _then(EventsChronologyFlowState(
preview: freezed == preview ? _self.preview : preview // ignore: cast_nullable_to_non_nullable
as Event?,
  ));
}
/// Create a copy of EventsChronologyFlowState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EventCopyWith<$Res>? get preview {
    if (_self.preview == null) {
    return null;
  }

  return $EventCopyWith<$Res>(_self.preview!, (value) {
    return _then(_self.copyWith(preview: value));
  });
}
}


/// Adds pattern-matching-related methods to [EventsChronologyFlowState].
extension EventsChronologyFlowStatePatterns on EventsChronologyFlowState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EventsChronologyFlowState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EventsChronologyFlowState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EventsChronologyFlowState value)  $default,){
final _that = this;
switch (_that) {
case _EventsChronologyFlowState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EventsChronologyFlowState value)?  $default,){
final _that = this;
switch (_that) {
case _EventsChronologyFlowState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Event? preview)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EventsChronologyFlowState() when $default != null:
return $default(_that.preview);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Event? preview)  $default,) {final _that = this;
switch (_that) {
case _EventsChronologyFlowState():
return $default(_that.preview);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Event? preview)?  $default,) {final _that = this;
switch (_that) {
case _EventsChronologyFlowState() when $default != null:
return $default(_that.preview);case _:
  return null;

}
}

}

/// @nodoc


class _EventsChronologyFlowState implements EventsChronologyFlowState {
  const _EventsChronologyFlowState({this.preview});
  

/// The event whose preview is open: the summary the list loaded, so
/// the preview needs no second request and the repository stays stateless.
@override final  Event? preview;

/// Create a copy of EventsChronologyFlowState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EventsChronologyFlowStateCopyWith<_EventsChronologyFlowState> get copyWith => __$EventsChronologyFlowStateCopyWithImpl<_EventsChronologyFlowState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EventsChronologyFlowState&&(identical(other.preview, preview) || other.preview == preview));
}


@override
int get hashCode {
    return Object.hash(runtimeType,preview);
}

@override
String toString() {
    return 'EventsChronologyFlowState(preview: $preview)';
}


}

/// @nodoc
abstract mixin class _$EventsChronologyFlowStateCopyWith<$Res> implements $EventsChronologyFlowStateCopyWith<$Res> {
  factory _$EventsChronologyFlowStateCopyWith(_EventsChronologyFlowState value, $Res Function(_EventsChronologyFlowState) _then) = __$EventsChronologyFlowStateCopyWithImpl;
@override @useResult
$Res call({
 Event? preview
});


@override $EventCopyWith<$Res>? get preview;

}
/// @nodoc
class __$EventsChronologyFlowStateCopyWithImpl<$Res>
    implements _$EventsChronologyFlowStateCopyWith<$Res> {
  __$EventsChronologyFlowStateCopyWithImpl(this._self, this._then);

  final _EventsChronologyFlowState _self;
  final $Res Function(_EventsChronologyFlowState) _then;

/// Create a copy of EventsChronologyFlowState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? preview = freezed,}) {
  return _then(_EventsChronologyFlowState(
preview: freezed == preview ? _self.preview : preview // ignore: cast_nullable_to_non_nullable
as Event?,
  ));
}

/// Create a copy of EventsChronologyFlowState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EventCopyWith<$Res>? get preview {
    if (_self.preview == null) {
    return null;
  }

  return $EventCopyWith<$Res>(_self.preview!, (value) {
    return _then(_self.copyWith(preview: value));
  });
}
}

// dart format on
