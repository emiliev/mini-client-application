// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'characters_powers_flow_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CharactersPowersFlowState {

/// The power the flow opened on; the flow starts from the id alone (plan 01 §4.4).
 PowerId get powerId;
/// Create a copy of CharactersPowersFlowState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CharactersPowersFlowStateCopyWith<CharactersPowersFlowState> get copyWith => _$CharactersPowersFlowStateCopyWithImpl<CharactersPowersFlowState>(this as CharactersPowersFlowState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CharactersPowersFlowState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CharactersPowersFlowState&&(identical(other.powerId, _this.powerId) || other.powerId == _this.powerId));
}


@override
int get hashCode {
  final _this = this as CharactersPowersFlowState;
  return Object.hash(runtimeType,_this.powerId);
}

@override
String toString() {
  final _this = this as CharactersPowersFlowState;
  return 'CharactersPowersFlowState(powerId: ${_this.powerId})';
}


}

/// @nodoc
abstract mixin class $CharactersPowersFlowStateCopyWith<$Res>  {
  factory $CharactersPowersFlowStateCopyWith(CharactersPowersFlowState value, $Res Function(CharactersPowersFlowState) _then) = _$CharactersPowersFlowStateCopyWithImpl;
@useResult
$Res call({
 PowerId powerId
});




}
/// @nodoc
class _$CharactersPowersFlowStateCopyWithImpl<$Res>
    implements $CharactersPowersFlowStateCopyWith<$Res> {
  _$CharactersPowersFlowStateCopyWithImpl(this._self, this._then);

  final CharactersPowersFlowState _self;
  final $Res Function(CharactersPowersFlowState) _then;

/// Create a copy of CharactersPowersFlowState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? powerId = null,}) {
  return _then(CharactersPowersFlowState(
powerId: null == powerId ? _self.powerId : powerId // ignore: cast_nullable_to_non_nullable
as PowerId,
  ));
}

}


/// Adds pattern-matching-related methods to [CharactersPowersFlowState].
extension CharactersPowersFlowStatePatterns on CharactersPowersFlowState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CharactersPowersFlowState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CharactersPowersFlowState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CharactersPowersFlowState value)  $default,){
final _that = this;
switch (_that) {
case _CharactersPowersFlowState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CharactersPowersFlowState value)?  $default,){
final _that = this;
switch (_that) {
case _CharactersPowersFlowState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( PowerId powerId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CharactersPowersFlowState() when $default != null:
return $default(_that.powerId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( PowerId powerId)  $default,) {final _that = this;
switch (_that) {
case _CharactersPowersFlowState():
return $default(_that.powerId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( PowerId powerId)?  $default,) {final _that = this;
switch (_that) {
case _CharactersPowersFlowState() when $default != null:
return $default(_that.powerId);case _:
  return null;

}
}

}

/// @nodoc


class _CharactersPowersFlowState implements CharactersPowersFlowState {
  const _CharactersPowersFlowState({required this.powerId});
  

/// The power the flow opened on; the flow starts from the id alone (plan 01 §4.4).
@override final  PowerId powerId;

/// Create a copy of CharactersPowersFlowState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CharactersPowersFlowStateCopyWith<_CharactersPowersFlowState> get copyWith => __$CharactersPowersFlowStateCopyWithImpl<_CharactersPowersFlowState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CharactersPowersFlowState&&(identical(other.powerId, powerId) || other.powerId == powerId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,powerId);
}

@override
String toString() {
    return 'CharactersPowersFlowState(powerId: $powerId)';
}


}

/// @nodoc
abstract mixin class _$CharactersPowersFlowStateCopyWith<$Res> implements $CharactersPowersFlowStateCopyWith<$Res> {
  factory _$CharactersPowersFlowStateCopyWith(_CharactersPowersFlowState value, $Res Function(_CharactersPowersFlowState) _then) = __$CharactersPowersFlowStateCopyWithImpl;
@override @useResult
$Res call({
 PowerId powerId
});




}
/// @nodoc
class __$CharactersPowersFlowStateCopyWithImpl<$Res>
    implements _$CharactersPowersFlowStateCopyWith<$Res> {
  __$CharactersPowersFlowStateCopyWithImpl(this._self, this._then);

  final _CharactersPowersFlowState _self;
  final $Res Function(_CharactersPowersFlowState) _then;

/// Create a copy of CharactersPowersFlowState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? powerId = null,}) {
  return _then(_CharactersPowersFlowState(
powerId: null == powerId ? _self.powerId : powerId // ignore: cast_nullable_to_non_nullable
as PowerId,
  ));
}


}

// dart format on
