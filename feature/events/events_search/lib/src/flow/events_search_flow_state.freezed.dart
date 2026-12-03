// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'events_search_flow_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$EventsSearchFlowState {

/// The query the flow opened with: the field starts with it and it is
/// searched at once. Null (the flow treats a blank query as none) opens on
/// the recent searches.
 String? get initialQuery;
/// Create a copy of EventsSearchFlowState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EventsSearchFlowStateCopyWith<EventsSearchFlowState> get copyWith => _$EventsSearchFlowStateCopyWithImpl<EventsSearchFlowState>(this as EventsSearchFlowState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as EventsSearchFlowState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EventsSearchFlowState&&(identical(other.initialQuery, _this.initialQuery) || other.initialQuery == _this.initialQuery));
}


@override
int get hashCode {
  final _this = this as EventsSearchFlowState;
  return Object.hash(runtimeType,_this.initialQuery);
}

@override
String toString() {
  final _this = this as EventsSearchFlowState;
  return 'EventsSearchFlowState(initialQuery: ${_this.initialQuery})';
}


}

/// @nodoc
abstract mixin class $EventsSearchFlowStateCopyWith<$Res>  {
  factory $EventsSearchFlowStateCopyWith(EventsSearchFlowState value, $Res Function(EventsSearchFlowState) _then) = _$EventsSearchFlowStateCopyWithImpl;
@useResult
$Res call({
 String? initialQuery
});




}
/// @nodoc
class _$EventsSearchFlowStateCopyWithImpl<$Res>
    implements $EventsSearchFlowStateCopyWith<$Res> {
  _$EventsSearchFlowStateCopyWithImpl(this._self, this._then);

  final EventsSearchFlowState _self;
  final $Res Function(EventsSearchFlowState) _then;

/// Create a copy of EventsSearchFlowState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? initialQuery = freezed,}) {
  return _then(EventsSearchFlowState(
initialQuery: freezed == initialQuery ? _self.initialQuery : initialQuery // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [EventsSearchFlowState].
extension EventsSearchFlowStatePatterns on EventsSearchFlowState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EventsSearchFlowState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EventsSearchFlowState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EventsSearchFlowState value)  $default,){
final _that = this;
switch (_that) {
case _EventsSearchFlowState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EventsSearchFlowState value)?  $default,){
final _that = this;
switch (_that) {
case _EventsSearchFlowState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? initialQuery)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EventsSearchFlowState() when $default != null:
return $default(_that.initialQuery);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? initialQuery)  $default,) {final _that = this;
switch (_that) {
case _EventsSearchFlowState():
return $default(_that.initialQuery);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? initialQuery)?  $default,) {final _that = this;
switch (_that) {
case _EventsSearchFlowState() when $default != null:
return $default(_that.initialQuery);case _:
  return null;

}
}

}

/// @nodoc


class _EventsSearchFlowState implements EventsSearchFlowState {
  const _EventsSearchFlowState({this.initialQuery});
  

/// The query the flow opened with: the field starts with it and it is
/// searched at once. Null (the flow treats a blank query as none) opens on
/// the recent searches.
@override final  String? initialQuery;

/// Create a copy of EventsSearchFlowState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EventsSearchFlowStateCopyWith<_EventsSearchFlowState> get copyWith => __$EventsSearchFlowStateCopyWithImpl<_EventsSearchFlowState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EventsSearchFlowState&&(identical(other.initialQuery, initialQuery) || other.initialQuery == initialQuery));
}


@override
int get hashCode {
    return Object.hash(runtimeType,initialQuery);
}

@override
String toString() {
    return 'EventsSearchFlowState(initialQuery: $initialQuery)';
}


}

/// @nodoc
abstract mixin class _$EventsSearchFlowStateCopyWith<$Res> implements $EventsSearchFlowStateCopyWith<$Res> {
  factory _$EventsSearchFlowStateCopyWith(_EventsSearchFlowState value, $Res Function(_EventsSearchFlowState) _then) = __$EventsSearchFlowStateCopyWithImpl;
@override @useResult
$Res call({
 String? initialQuery
});




}
/// @nodoc
class __$EventsSearchFlowStateCopyWithImpl<$Res>
    implements _$EventsSearchFlowStateCopyWith<$Res> {
  __$EventsSearchFlowStateCopyWithImpl(this._self, this._then);

  final _EventsSearchFlowState _self;
  final $Res Function(_EventsSearchFlowState) _then;

/// Create a copy of EventsSearchFlowState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? initialQuery = freezed,}) {
  return _then(_EventsSearchFlowState(
initialQuery: freezed == initialQuery ? _self.initialQuery : initialQuery // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
