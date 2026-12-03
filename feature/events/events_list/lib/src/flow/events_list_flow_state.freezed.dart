// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'events_list_flow_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$EventsListFlowState {

/// The event whose preview is open: the summary the list loaded, so
/// the preview needs no second request and the repository stays stateless.
 Event? get preview;
/// Create a copy of EventsListFlowState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EventsListFlowStateCopyWith<EventsListFlowState> get copyWith => _$EventsListFlowStateCopyWithImpl<EventsListFlowState>(this as EventsListFlowState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as EventsListFlowState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EventsListFlowState&&(identical(other.preview, _this.preview) || other.preview == _this.preview));
}


@override
int get hashCode {
  final _this = this as EventsListFlowState;
  return Object.hash(runtimeType,_this.preview);
}

@override
String toString() {
  final _this = this as EventsListFlowState;
  return 'EventsListFlowState(preview: ${_this.preview})';
}


}

/// @nodoc
abstract mixin class $EventsListFlowStateCopyWith<$Res>  {
  factory $EventsListFlowStateCopyWith(EventsListFlowState value, $Res Function(EventsListFlowState) _then) = _$EventsListFlowStateCopyWithImpl;
@useResult
$Res call({
 Event? preview
});


$EventCopyWith<$Res>? get preview;

}
/// @nodoc
class _$EventsListFlowStateCopyWithImpl<$Res>
    implements $EventsListFlowStateCopyWith<$Res> {
  _$EventsListFlowStateCopyWithImpl(this._self, this._then);

  final EventsListFlowState _self;
  final $Res Function(EventsListFlowState) _then;

/// Create a copy of EventsListFlowState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? preview = freezed,}) {
  return _then(EventsListFlowState(
preview: freezed == preview ? _self.preview : preview // ignore: cast_nullable_to_non_nullable
as Event?,
  ));
}
/// Create a copy of EventsListFlowState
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


/// Adds pattern-matching-related methods to [EventsListFlowState].
extension EventsListFlowStatePatterns on EventsListFlowState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EventsListFlowState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EventsListFlowState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EventsListFlowState value)  $default,){
final _that = this;
switch (_that) {
case _EventsListFlowState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EventsListFlowState value)?  $default,){
final _that = this;
switch (_that) {
case _EventsListFlowState() when $default != null:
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
case _EventsListFlowState() when $default != null:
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
case _EventsListFlowState():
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
case _EventsListFlowState() when $default != null:
return $default(_that.preview);case _:
  return null;

}
}

}

/// @nodoc


class _EventsListFlowState implements EventsListFlowState {
  const _EventsListFlowState({this.preview});
  

/// The event whose preview is open: the summary the list loaded, so
/// the preview needs no second request and the repository stays stateless.
@override final  Event? preview;

/// Create a copy of EventsListFlowState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EventsListFlowStateCopyWith<_EventsListFlowState> get copyWith => __$EventsListFlowStateCopyWithImpl<_EventsListFlowState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EventsListFlowState&&(identical(other.preview, preview) || other.preview == preview));
}


@override
int get hashCode {
    return Object.hash(runtimeType,preview);
}

@override
String toString() {
    return 'EventsListFlowState(preview: $preview)';
}


}

/// @nodoc
abstract mixin class _$EventsListFlowStateCopyWith<$Res> implements $EventsListFlowStateCopyWith<$Res> {
  factory _$EventsListFlowStateCopyWith(_EventsListFlowState value, $Res Function(_EventsListFlowState) _then) = __$EventsListFlowStateCopyWithImpl;
@override @useResult
$Res call({
 Event? preview
});


@override $EventCopyWith<$Res>? get preview;

}
/// @nodoc
class __$EventsListFlowStateCopyWithImpl<$Res>
    implements _$EventsListFlowStateCopyWith<$Res> {
  __$EventsListFlowStateCopyWithImpl(this._self, this._then);

  final _EventsListFlowState _self;
  final $Res Function(_EventsListFlowState) _then;

/// Create a copy of EventsListFlowState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? preview = freezed,}) {
  return _then(_EventsListFlowState(
preview: freezed == preview ? _self.preview : preview // ignore: cast_nullable_to_non_nullable
as Event?,
  ));
}

/// Create a copy of EventsListFlowState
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
