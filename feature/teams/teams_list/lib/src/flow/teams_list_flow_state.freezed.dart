// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'teams_list_flow_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TeamsListFlowState {

/// The team whose preview is open: the summary the list loaded, so
/// the preview needs no second request and the repository stays stateless.
 Team? get preview;
/// Create a copy of TeamsListFlowState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TeamsListFlowStateCopyWith<TeamsListFlowState> get copyWith => _$TeamsListFlowStateCopyWithImpl<TeamsListFlowState>(this as TeamsListFlowState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as TeamsListFlowState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TeamsListFlowState&&(identical(other.preview, _this.preview) || other.preview == _this.preview));
}


@override
int get hashCode {
  final _this = this as TeamsListFlowState;
  return Object.hash(runtimeType,_this.preview);
}

@override
String toString() {
  final _this = this as TeamsListFlowState;
  return 'TeamsListFlowState(preview: ${_this.preview})';
}


}

/// @nodoc
abstract mixin class $TeamsListFlowStateCopyWith<$Res>  {
  factory $TeamsListFlowStateCopyWith(TeamsListFlowState value, $Res Function(TeamsListFlowState) _then) = _$TeamsListFlowStateCopyWithImpl;
@useResult
$Res call({
 Team? preview
});


$TeamCopyWith<$Res>? get preview;

}
/// @nodoc
class _$TeamsListFlowStateCopyWithImpl<$Res>
    implements $TeamsListFlowStateCopyWith<$Res> {
  _$TeamsListFlowStateCopyWithImpl(this._self, this._then);

  final TeamsListFlowState _self;
  final $Res Function(TeamsListFlowState) _then;

/// Create a copy of TeamsListFlowState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? preview = freezed,}) {
  return _then(TeamsListFlowState(
preview: freezed == preview ? _self.preview : preview // ignore: cast_nullable_to_non_nullable
as Team?,
  ));
}
/// Create a copy of TeamsListFlowState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TeamCopyWith<$Res>? get preview {
    if (_self.preview == null) {
    return null;
  }

  return $TeamCopyWith<$Res>(_self.preview!, (value) {
    return _then(_self.copyWith(preview: value));
  });
}
}


/// Adds pattern-matching-related methods to [TeamsListFlowState].
extension TeamsListFlowStatePatterns on TeamsListFlowState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TeamsListFlowState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TeamsListFlowState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TeamsListFlowState value)  $default,){
final _that = this;
switch (_that) {
case _TeamsListFlowState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TeamsListFlowState value)?  $default,){
final _that = this;
switch (_that) {
case _TeamsListFlowState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Team? preview)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TeamsListFlowState() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Team? preview)  $default,) {final _that = this;
switch (_that) {
case _TeamsListFlowState():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Team? preview)?  $default,) {final _that = this;
switch (_that) {
case _TeamsListFlowState() when $default != null:
return $default(_that.preview);case _:
  return null;

}
}

}

/// @nodoc


class _TeamsListFlowState implements TeamsListFlowState {
  const _TeamsListFlowState({this.preview});
  

/// The team whose preview is open: the summary the list loaded, so
/// the preview needs no second request and the repository stays stateless.
@override final  Team? preview;

/// Create a copy of TeamsListFlowState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TeamsListFlowStateCopyWith<_TeamsListFlowState> get copyWith => __$TeamsListFlowStateCopyWithImpl<_TeamsListFlowState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TeamsListFlowState&&(identical(other.preview, preview) || other.preview == preview));
}


@override
int get hashCode {
    return Object.hash(runtimeType,preview);
}

@override
String toString() {
    return 'TeamsListFlowState(preview: $preview)';
}


}

/// @nodoc
abstract mixin class _$TeamsListFlowStateCopyWith<$Res> implements $TeamsListFlowStateCopyWith<$Res> {
  factory _$TeamsListFlowStateCopyWith(_TeamsListFlowState value, $Res Function(_TeamsListFlowState) _then) = __$TeamsListFlowStateCopyWithImpl;
@override @useResult
$Res call({
 Team? preview
});


@override $TeamCopyWith<$Res>? get preview;

}
/// @nodoc
class __$TeamsListFlowStateCopyWithImpl<$Res>
    implements _$TeamsListFlowStateCopyWith<$Res> {
  __$TeamsListFlowStateCopyWithImpl(this._self, this._then);

  final _TeamsListFlowState _self;
  final $Res Function(_TeamsListFlowState) _then;

/// Create a copy of TeamsListFlowState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? preview = freezed,}) {
  return _then(_TeamsListFlowState(
preview: freezed == preview ? _self.preview : preview // ignore: cast_nullable_to_non_nullable
as Team?,
  ));
}

/// Create a copy of TeamsListFlowState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TeamCopyWith<$Res>? get preview {
    if (_self.preview == null) {
    return null;
  }

  return $TeamCopyWith<$Res>(_self.preview!, (value) {
    return _then(_self.copyWith(preview: value));
  });
}
}

// dart format on
