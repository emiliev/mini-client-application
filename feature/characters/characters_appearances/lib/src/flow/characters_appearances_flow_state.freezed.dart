// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'characters_appearances_flow_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CharactersAppearancesFlowState {

/// The appearance whose preview is open: the summary the list loaded, so
/// the preview needs no second request and the repository stays stateless.
 Appearance? get preview;
/// Create a copy of CharactersAppearancesFlowState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CharactersAppearancesFlowStateCopyWith<CharactersAppearancesFlowState> get copyWith => _$CharactersAppearancesFlowStateCopyWithImpl<CharactersAppearancesFlowState>(this as CharactersAppearancesFlowState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CharactersAppearancesFlowState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CharactersAppearancesFlowState&&(identical(other.preview, _this.preview) || other.preview == _this.preview));
}


@override
int get hashCode {
  final _this = this as CharactersAppearancesFlowState;
  return Object.hash(runtimeType,_this.preview);
}

@override
String toString() {
  final _this = this as CharactersAppearancesFlowState;
  return 'CharactersAppearancesFlowState(preview: ${_this.preview})';
}


}

/// @nodoc
abstract mixin class $CharactersAppearancesFlowStateCopyWith<$Res>  {
  factory $CharactersAppearancesFlowStateCopyWith(CharactersAppearancesFlowState value, $Res Function(CharactersAppearancesFlowState) _then) = _$CharactersAppearancesFlowStateCopyWithImpl;
@useResult
$Res call({
 Appearance? preview
});


$AppearanceCopyWith<$Res>? get preview;

}
/// @nodoc
class _$CharactersAppearancesFlowStateCopyWithImpl<$Res>
    implements $CharactersAppearancesFlowStateCopyWith<$Res> {
  _$CharactersAppearancesFlowStateCopyWithImpl(this._self, this._then);

  final CharactersAppearancesFlowState _self;
  final $Res Function(CharactersAppearancesFlowState) _then;

/// Create a copy of CharactersAppearancesFlowState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? preview = freezed,}) {
  return _then(CharactersAppearancesFlowState(
preview: freezed == preview ? _self.preview : preview // ignore: cast_nullable_to_non_nullable
as Appearance?,
  ));
}
/// Create a copy of CharactersAppearancesFlowState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AppearanceCopyWith<$Res>? get preview {
    if (_self.preview == null) {
    return null;
  }

  return $AppearanceCopyWith<$Res>(_self.preview!, (value) {
    return _then(_self.copyWith(preview: value));
  });
}
}


/// Adds pattern-matching-related methods to [CharactersAppearancesFlowState].
extension CharactersAppearancesFlowStatePatterns on CharactersAppearancesFlowState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CharactersAppearancesFlowState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CharactersAppearancesFlowState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CharactersAppearancesFlowState value)  $default,){
final _that = this;
switch (_that) {
case _CharactersAppearancesFlowState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CharactersAppearancesFlowState value)?  $default,){
final _that = this;
switch (_that) {
case _CharactersAppearancesFlowState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Appearance? preview)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CharactersAppearancesFlowState() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Appearance? preview)  $default,) {final _that = this;
switch (_that) {
case _CharactersAppearancesFlowState():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Appearance? preview)?  $default,) {final _that = this;
switch (_that) {
case _CharactersAppearancesFlowState() when $default != null:
return $default(_that.preview);case _:
  return null;

}
}

}

/// @nodoc


class _CharactersAppearancesFlowState implements CharactersAppearancesFlowState {
  const _CharactersAppearancesFlowState({this.preview});
  

/// The appearance whose preview is open: the summary the list loaded, so
/// the preview needs no second request and the repository stays stateless.
@override final  Appearance? preview;

/// Create a copy of CharactersAppearancesFlowState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CharactersAppearancesFlowStateCopyWith<_CharactersAppearancesFlowState> get copyWith => __$CharactersAppearancesFlowStateCopyWithImpl<_CharactersAppearancesFlowState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CharactersAppearancesFlowState&&(identical(other.preview, preview) || other.preview == preview));
}


@override
int get hashCode {
    return Object.hash(runtimeType,preview);
}

@override
String toString() {
    return 'CharactersAppearancesFlowState(preview: $preview)';
}


}

/// @nodoc
abstract mixin class _$CharactersAppearancesFlowStateCopyWith<$Res> implements $CharactersAppearancesFlowStateCopyWith<$Res> {
  factory _$CharactersAppearancesFlowStateCopyWith(_CharactersAppearancesFlowState value, $Res Function(_CharactersAppearancesFlowState) _then) = __$CharactersAppearancesFlowStateCopyWithImpl;
@override @useResult
$Res call({
 Appearance? preview
});


@override $AppearanceCopyWith<$Res>? get preview;

}
/// @nodoc
class __$CharactersAppearancesFlowStateCopyWithImpl<$Res>
    implements _$CharactersAppearancesFlowStateCopyWith<$Res> {
  __$CharactersAppearancesFlowStateCopyWithImpl(this._self, this._then);

  final _CharactersAppearancesFlowState _self;
  final $Res Function(_CharactersAppearancesFlowState) _then;

/// Create a copy of CharactersAppearancesFlowState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? preview = freezed,}) {
  return _then(_CharactersAppearancesFlowState(
preview: freezed == preview ? _self.preview : preview // ignore: cast_nullable_to_non_nullable
as Appearance?,
  ));
}

/// Create a copy of CharactersAppearancesFlowState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AppearanceCopyWith<$Res>? get preview {
    if (_self.preview == null) {
    return null;
  }

  return $AppearanceCopyWith<$Res>(_self.preview!, (value) {
    return _then(_self.copyWith(preview: value));
  });
}
}

// dart format on
