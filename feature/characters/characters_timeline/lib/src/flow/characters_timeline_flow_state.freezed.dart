// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'characters_timeline_flow_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CharactersTimelineFlowState {

/// The moment the flow opened on; the flow starts from the id alone (plan 01 §4.4).
 MomentId get momentId;
/// Create a copy of CharactersTimelineFlowState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CharactersTimelineFlowStateCopyWith<CharactersTimelineFlowState> get copyWith => _$CharactersTimelineFlowStateCopyWithImpl<CharactersTimelineFlowState>(this as CharactersTimelineFlowState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CharactersTimelineFlowState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CharactersTimelineFlowState&&(identical(other.momentId, _this.momentId) || other.momentId == _this.momentId));
}


@override
int get hashCode {
  final _this = this as CharactersTimelineFlowState;
  return Object.hash(runtimeType,_this.momentId);
}

@override
String toString() {
  final _this = this as CharactersTimelineFlowState;
  return 'CharactersTimelineFlowState(momentId: ${_this.momentId})';
}


}

/// @nodoc
abstract mixin class $CharactersTimelineFlowStateCopyWith<$Res>  {
  factory $CharactersTimelineFlowStateCopyWith(CharactersTimelineFlowState value, $Res Function(CharactersTimelineFlowState) _then) = _$CharactersTimelineFlowStateCopyWithImpl;
@useResult
$Res call({
 MomentId momentId
});




}
/// @nodoc
class _$CharactersTimelineFlowStateCopyWithImpl<$Res>
    implements $CharactersTimelineFlowStateCopyWith<$Res> {
  _$CharactersTimelineFlowStateCopyWithImpl(this._self, this._then);

  final CharactersTimelineFlowState _self;
  final $Res Function(CharactersTimelineFlowState) _then;

/// Create a copy of CharactersTimelineFlowState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? momentId = null,}) {
  return _then(CharactersTimelineFlowState(
momentId: null == momentId ? _self.momentId : momentId // ignore: cast_nullable_to_non_nullable
as MomentId,
  ));
}

}


/// Adds pattern-matching-related methods to [CharactersTimelineFlowState].
extension CharactersTimelineFlowStatePatterns on CharactersTimelineFlowState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CharactersTimelineFlowState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CharactersTimelineFlowState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CharactersTimelineFlowState value)  $default,){
final _that = this;
switch (_that) {
case _CharactersTimelineFlowState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CharactersTimelineFlowState value)?  $default,){
final _that = this;
switch (_that) {
case _CharactersTimelineFlowState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( MomentId momentId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CharactersTimelineFlowState() when $default != null:
return $default(_that.momentId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( MomentId momentId)  $default,) {final _that = this;
switch (_that) {
case _CharactersTimelineFlowState():
return $default(_that.momentId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( MomentId momentId)?  $default,) {final _that = this;
switch (_that) {
case _CharactersTimelineFlowState() when $default != null:
return $default(_that.momentId);case _:
  return null;

}
}

}

/// @nodoc


class _CharactersTimelineFlowState implements CharactersTimelineFlowState {
  const _CharactersTimelineFlowState({required this.momentId});
  

/// The moment the flow opened on; the flow starts from the id alone (plan 01 §4.4).
@override final  MomentId momentId;

/// Create a copy of CharactersTimelineFlowState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CharactersTimelineFlowStateCopyWith<_CharactersTimelineFlowState> get copyWith => __$CharactersTimelineFlowStateCopyWithImpl<_CharactersTimelineFlowState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CharactersTimelineFlowState&&(identical(other.momentId, momentId) || other.momentId == momentId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,momentId);
}

@override
String toString() {
    return 'CharactersTimelineFlowState(momentId: $momentId)';
}


}

/// @nodoc
abstract mixin class _$CharactersTimelineFlowStateCopyWith<$Res> implements $CharactersTimelineFlowStateCopyWith<$Res> {
  factory _$CharactersTimelineFlowStateCopyWith(_CharactersTimelineFlowState value, $Res Function(_CharactersTimelineFlowState) _then) = __$CharactersTimelineFlowStateCopyWithImpl;
@override @useResult
$Res call({
 MomentId momentId
});




}
/// @nodoc
class __$CharactersTimelineFlowStateCopyWithImpl<$Res>
    implements _$CharactersTimelineFlowStateCopyWith<$Res> {
  __$CharactersTimelineFlowStateCopyWithImpl(this._self, this._then);

  final _CharactersTimelineFlowState _self;
  final $Res Function(_CharactersTimelineFlowState) _then;

/// Create a copy of CharactersTimelineFlowState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? momentId = null,}) {
  return _then(_CharactersTimelineFlowState(
momentId: null == momentId ? _self.momentId : momentId // ignore: cast_nullable_to_non_nullable
as MomentId,
  ));
}


}

// dart format on
