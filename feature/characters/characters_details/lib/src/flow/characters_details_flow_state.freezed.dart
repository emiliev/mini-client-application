// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'characters_details_flow_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CharacterDetailsFlowState {

/// The character the flow opened on (`/characters/:id`); the flow starts
/// from the id alone (plan 01 §4.4).
 CharacterId get characterId;
/// Create a copy of CharacterDetailsFlowState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CharacterDetailsFlowStateCopyWith<CharacterDetailsFlowState> get copyWith => _$CharacterDetailsFlowStateCopyWithImpl<CharacterDetailsFlowState>(this as CharacterDetailsFlowState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CharacterDetailsFlowState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CharacterDetailsFlowState&&(identical(other.characterId, _this.characterId) || other.characterId == _this.characterId));
}


@override
int get hashCode {
  final _this = this as CharacterDetailsFlowState;
  return Object.hash(runtimeType,_this.characterId);
}

@override
String toString() {
  final _this = this as CharacterDetailsFlowState;
  return 'CharacterDetailsFlowState(characterId: ${_this.characterId})';
}


}

/// @nodoc
abstract mixin class $CharacterDetailsFlowStateCopyWith<$Res>  {
  factory $CharacterDetailsFlowStateCopyWith(CharacterDetailsFlowState value, $Res Function(CharacterDetailsFlowState) _then) = _$CharacterDetailsFlowStateCopyWithImpl;
@useResult
$Res call({
 CharacterId characterId
});




}
/// @nodoc
class _$CharacterDetailsFlowStateCopyWithImpl<$Res>
    implements $CharacterDetailsFlowStateCopyWith<$Res> {
  _$CharacterDetailsFlowStateCopyWithImpl(this._self, this._then);

  final CharacterDetailsFlowState _self;
  final $Res Function(CharacterDetailsFlowState) _then;

/// Create a copy of CharacterDetailsFlowState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? characterId = null,}) {
  return _then(CharacterDetailsFlowState(
characterId: null == characterId ? _self.characterId : characterId // ignore: cast_nullable_to_non_nullable
as CharacterId,
  ));
}

}


/// Adds pattern-matching-related methods to [CharacterDetailsFlowState].
extension CharacterDetailsFlowStatePatterns on CharacterDetailsFlowState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CharacterDetailsFlowState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CharacterDetailsFlowState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CharacterDetailsFlowState value)  $default,){
final _that = this;
switch (_that) {
case _CharacterDetailsFlowState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CharacterDetailsFlowState value)?  $default,){
final _that = this;
switch (_that) {
case _CharacterDetailsFlowState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CharacterId characterId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CharacterDetailsFlowState() when $default != null:
return $default(_that.characterId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CharacterId characterId)  $default,) {final _that = this;
switch (_that) {
case _CharacterDetailsFlowState():
return $default(_that.characterId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CharacterId characterId)?  $default,) {final _that = this;
switch (_that) {
case _CharacterDetailsFlowState() when $default != null:
return $default(_that.characterId);case _:
  return null;

}
}

}

/// @nodoc


class _CharacterDetailsFlowState implements CharacterDetailsFlowState {
  const _CharacterDetailsFlowState({required this.characterId});
  

/// The character the flow opened on (`/characters/:id`); the flow starts
/// from the id alone (plan 01 §4.4).
@override final  CharacterId characterId;

/// Create a copy of CharacterDetailsFlowState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CharacterDetailsFlowStateCopyWith<_CharacterDetailsFlowState> get copyWith => __$CharacterDetailsFlowStateCopyWithImpl<_CharacterDetailsFlowState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CharacterDetailsFlowState&&(identical(other.characterId, characterId) || other.characterId == characterId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,characterId);
}

@override
String toString() {
    return 'CharacterDetailsFlowState(characterId: $characterId)';
}


}

/// @nodoc
abstract mixin class _$CharacterDetailsFlowStateCopyWith<$Res> implements $CharacterDetailsFlowStateCopyWith<$Res> {
  factory _$CharacterDetailsFlowStateCopyWith(_CharacterDetailsFlowState value, $Res Function(_CharacterDetailsFlowState) _then) = __$CharacterDetailsFlowStateCopyWithImpl;
@override @useResult
$Res call({
 CharacterId characterId
});




}
/// @nodoc
class __$CharacterDetailsFlowStateCopyWithImpl<$Res>
    implements _$CharacterDetailsFlowStateCopyWith<$Res> {
  __$CharacterDetailsFlowStateCopyWithImpl(this._self, this._then);

  final _CharacterDetailsFlowState _self;
  final $Res Function(_CharacterDetailsFlowState) _then;

/// Create a copy of CharacterDetailsFlowState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? characterId = null,}) {
  return _then(_CharacterDetailsFlowState(
characterId: null == characterId ? _self.characterId : characterId // ignore: cast_nullable_to_non_nullable
as CharacterId,
  ));
}


}

// dart format on
