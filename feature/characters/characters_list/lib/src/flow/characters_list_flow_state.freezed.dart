// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'characters_list_flow_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CharactersListFlowState {

/// The team the list is filtered to; null for every team.
 String? get teamId;/// The character whose preview is open: the summary the list loaded, so
/// the preview needs no second request and the repository stays stateless.
 Character? get preview;
/// Create a copy of CharactersListFlowState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CharactersListFlowStateCopyWith<CharactersListFlowState> get copyWith => _$CharactersListFlowStateCopyWithImpl<CharactersListFlowState>(this as CharactersListFlowState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CharactersListFlowState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CharactersListFlowState&&(identical(other.teamId, _this.teamId) || other.teamId == _this.teamId)&&(identical(other.preview, _this.preview) || other.preview == _this.preview));
}


@override
int get hashCode {
  final _this = this as CharactersListFlowState;
  return Object.hash(runtimeType,_this.teamId,_this.preview);
}

@override
String toString() {
  final _this = this as CharactersListFlowState;
  return 'CharactersListFlowState(teamId: ${_this.teamId}, preview: ${_this.preview})';
}


}

/// @nodoc
abstract mixin class $CharactersListFlowStateCopyWith<$Res>  {
  factory $CharactersListFlowStateCopyWith(CharactersListFlowState value, $Res Function(CharactersListFlowState) _then) = _$CharactersListFlowStateCopyWithImpl;
@useResult
$Res call({
 String? teamId, Character? preview
});


$CharacterCopyWith<$Res>? get preview;

}
/// @nodoc
class _$CharactersListFlowStateCopyWithImpl<$Res>
    implements $CharactersListFlowStateCopyWith<$Res> {
  _$CharactersListFlowStateCopyWithImpl(this._self, this._then);

  final CharactersListFlowState _self;
  final $Res Function(CharactersListFlowState) _then;

/// Create a copy of CharactersListFlowState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? teamId = freezed,Object? preview = freezed,}) {
  return _then(CharactersListFlowState(
teamId: freezed == teamId ? _self.teamId : teamId // ignore: cast_nullable_to_non_nullable
as String?,preview: freezed == preview ? _self.preview : preview // ignore: cast_nullable_to_non_nullable
as Character?,
  ));
}
/// Create a copy of CharactersListFlowState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CharacterCopyWith<$Res>? get preview {
    if (_self.preview == null) {
    return null;
  }

  return $CharacterCopyWith<$Res>(_self.preview!, (value) {
    return _then(_self.copyWith(preview: value));
  });
}
}


/// Adds pattern-matching-related methods to [CharactersListFlowState].
extension CharactersListFlowStatePatterns on CharactersListFlowState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CharactersListFlowState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CharactersListFlowState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CharactersListFlowState value)  $default,){
final _that = this;
switch (_that) {
case _CharactersListFlowState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CharactersListFlowState value)?  $default,){
final _that = this;
switch (_that) {
case _CharactersListFlowState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? teamId,  Character? preview)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CharactersListFlowState() when $default != null:
return $default(_that.teamId,_that.preview);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? teamId,  Character? preview)  $default,) {final _that = this;
switch (_that) {
case _CharactersListFlowState():
return $default(_that.teamId,_that.preview);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? teamId,  Character? preview)?  $default,) {final _that = this;
switch (_that) {
case _CharactersListFlowState() when $default != null:
return $default(_that.teamId,_that.preview);case _:
  return null;

}
}

}

/// @nodoc


class _CharactersListFlowState implements CharactersListFlowState {
  const _CharactersListFlowState({this.teamId, this.preview});
  

/// The team the list is filtered to; null for every team.
@override final  String? teamId;
/// The character whose preview is open: the summary the list loaded, so
/// the preview needs no second request and the repository stays stateless.
@override final  Character? preview;

/// Create a copy of CharactersListFlowState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CharactersListFlowStateCopyWith<_CharactersListFlowState> get copyWith => __$CharactersListFlowStateCopyWithImpl<_CharactersListFlowState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CharactersListFlowState&&(identical(other.teamId, teamId) || other.teamId == teamId)&&(identical(other.preview, preview) || other.preview == preview));
}


@override
int get hashCode {
    return Object.hash(runtimeType,teamId,preview);
}

@override
String toString() {
    return 'CharactersListFlowState(teamId: $teamId, preview: $preview)';
}


}

/// @nodoc
abstract mixin class _$CharactersListFlowStateCopyWith<$Res> implements $CharactersListFlowStateCopyWith<$Res> {
  factory _$CharactersListFlowStateCopyWith(_CharactersListFlowState value, $Res Function(_CharactersListFlowState) _then) = __$CharactersListFlowStateCopyWithImpl;
@override @useResult
$Res call({
 String? teamId, Character? preview
});


@override $CharacterCopyWith<$Res>? get preview;

}
/// @nodoc
class __$CharactersListFlowStateCopyWithImpl<$Res>
    implements _$CharactersListFlowStateCopyWith<$Res> {
  __$CharactersListFlowStateCopyWithImpl(this._self, this._then);

  final _CharactersListFlowState _self;
  final $Res Function(_CharactersListFlowState) _then;

/// Create a copy of CharactersListFlowState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? teamId = freezed,Object? preview = freezed,}) {
  return _then(_CharactersListFlowState(
teamId: freezed == teamId ? _self.teamId : teamId // ignore: cast_nullable_to_non_nullable
as String?,preview: freezed == preview ? _self.preview : preview // ignore: cast_nullable_to_non_nullable
as Character?,
  ));
}

/// Create a copy of CharactersListFlowState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CharacterCopyWith<$Res>? get preview {
    if (_self.preview == null) {
    return null;
  }

  return $CharacterCopyWith<$Res>(_self.preview!, (value) {
    return _then(_self.copyWith(preview: value));
  });
}
}

// dart format on
