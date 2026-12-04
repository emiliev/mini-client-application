// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'community_leaderboard_flow_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CommunityLeaderboardFlowState {

/// The leader whose preview is open: the summary the list loaded, so
/// the preview needs no second request and the repository stays stateless.
 Leader? get preview;
/// Create a copy of CommunityLeaderboardFlowState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CommunityLeaderboardFlowStateCopyWith<CommunityLeaderboardFlowState> get copyWith => _$CommunityLeaderboardFlowStateCopyWithImpl<CommunityLeaderboardFlowState>(this as CommunityLeaderboardFlowState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CommunityLeaderboardFlowState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CommunityLeaderboardFlowState&&(identical(other.preview, _this.preview) || other.preview == _this.preview));
}


@override
int get hashCode {
  final _this = this as CommunityLeaderboardFlowState;
  return Object.hash(runtimeType,_this.preview);
}

@override
String toString() {
  final _this = this as CommunityLeaderboardFlowState;
  return 'CommunityLeaderboardFlowState(preview: ${_this.preview})';
}


}

/// @nodoc
abstract mixin class $CommunityLeaderboardFlowStateCopyWith<$Res>  {
  factory $CommunityLeaderboardFlowStateCopyWith(CommunityLeaderboardFlowState value, $Res Function(CommunityLeaderboardFlowState) _then) = _$CommunityLeaderboardFlowStateCopyWithImpl;
@useResult
$Res call({
 Leader? preview
});


$LeaderCopyWith<$Res>? get preview;

}
/// @nodoc
class _$CommunityLeaderboardFlowStateCopyWithImpl<$Res>
    implements $CommunityLeaderboardFlowStateCopyWith<$Res> {
  _$CommunityLeaderboardFlowStateCopyWithImpl(this._self, this._then);

  final CommunityLeaderboardFlowState _self;
  final $Res Function(CommunityLeaderboardFlowState) _then;

/// Create a copy of CommunityLeaderboardFlowState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? preview = freezed,}) {
  return _then(CommunityLeaderboardFlowState(
preview: freezed == preview ? _self.preview : preview // ignore: cast_nullable_to_non_nullable
as Leader?,
  ));
}
/// Create a copy of CommunityLeaderboardFlowState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LeaderCopyWith<$Res>? get preview {
    if (_self.preview == null) {
    return null;
  }

  return $LeaderCopyWith<$Res>(_self.preview!, (value) {
    return _then(_self.copyWith(preview: value));
  });
}
}


/// Adds pattern-matching-related methods to [CommunityLeaderboardFlowState].
extension CommunityLeaderboardFlowStatePatterns on CommunityLeaderboardFlowState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CommunityLeaderboardFlowState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CommunityLeaderboardFlowState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CommunityLeaderboardFlowState value)  $default,){
final _that = this;
switch (_that) {
case _CommunityLeaderboardFlowState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CommunityLeaderboardFlowState value)?  $default,){
final _that = this;
switch (_that) {
case _CommunityLeaderboardFlowState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Leader? preview)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CommunityLeaderboardFlowState() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Leader? preview)  $default,) {final _that = this;
switch (_that) {
case _CommunityLeaderboardFlowState():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Leader? preview)?  $default,) {final _that = this;
switch (_that) {
case _CommunityLeaderboardFlowState() when $default != null:
return $default(_that.preview);case _:
  return null;

}
}

}

/// @nodoc


class _CommunityLeaderboardFlowState implements CommunityLeaderboardFlowState {
  const _CommunityLeaderboardFlowState({this.preview});
  

/// The leader whose preview is open: the summary the list loaded, so
/// the preview needs no second request and the repository stays stateless.
@override final  Leader? preview;

/// Create a copy of CommunityLeaderboardFlowState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CommunityLeaderboardFlowStateCopyWith<_CommunityLeaderboardFlowState> get copyWith => __$CommunityLeaderboardFlowStateCopyWithImpl<_CommunityLeaderboardFlowState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CommunityLeaderboardFlowState&&(identical(other.preview, preview) || other.preview == preview));
}


@override
int get hashCode {
    return Object.hash(runtimeType,preview);
}

@override
String toString() {
    return 'CommunityLeaderboardFlowState(preview: $preview)';
}


}

/// @nodoc
abstract mixin class _$CommunityLeaderboardFlowStateCopyWith<$Res> implements $CommunityLeaderboardFlowStateCopyWith<$Res> {
  factory _$CommunityLeaderboardFlowStateCopyWith(_CommunityLeaderboardFlowState value, $Res Function(_CommunityLeaderboardFlowState) _then) = __$CommunityLeaderboardFlowStateCopyWithImpl;
@override @useResult
$Res call({
 Leader? preview
});


@override $LeaderCopyWith<$Res>? get preview;

}
/// @nodoc
class __$CommunityLeaderboardFlowStateCopyWithImpl<$Res>
    implements _$CommunityLeaderboardFlowStateCopyWith<$Res> {
  __$CommunityLeaderboardFlowStateCopyWithImpl(this._self, this._then);

  final _CommunityLeaderboardFlowState _self;
  final $Res Function(_CommunityLeaderboardFlowState) _then;

/// Create a copy of CommunityLeaderboardFlowState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? preview = freezed,}) {
  return _then(_CommunityLeaderboardFlowState(
preview: freezed == preview ? _self.preview : preview // ignore: cast_nullable_to_non_nullable
as Leader?,
  ));
}

/// Create a copy of CommunityLeaderboardFlowState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LeaderCopyWith<$Res>? get preview {
    if (_self.preview == null) {
    return null;
  }

  return $LeaderCopyWith<$Res>(_self.preview!, (value) {
    return _then(_self.copyWith(preview: value));
  });
}
}

// dart format on
