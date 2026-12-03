// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'profile_achievements_flow_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProfileAchievementsFlowState {

/// The achievement whose preview is open: the summary the list loaded, so
/// the preview needs no second request and the repository stays stateless.
 Achievement? get preview;
/// Create a copy of ProfileAchievementsFlowState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProfileAchievementsFlowStateCopyWith<ProfileAchievementsFlowState> get copyWith => _$ProfileAchievementsFlowStateCopyWithImpl<ProfileAchievementsFlowState>(this as ProfileAchievementsFlowState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ProfileAchievementsFlowState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProfileAchievementsFlowState&&(identical(other.preview, _this.preview) || other.preview == _this.preview));
}


@override
int get hashCode {
  final _this = this as ProfileAchievementsFlowState;
  return Object.hash(runtimeType,_this.preview);
}

@override
String toString() {
  final _this = this as ProfileAchievementsFlowState;
  return 'ProfileAchievementsFlowState(preview: ${_this.preview})';
}


}

/// @nodoc
abstract mixin class $ProfileAchievementsFlowStateCopyWith<$Res>  {
  factory $ProfileAchievementsFlowStateCopyWith(ProfileAchievementsFlowState value, $Res Function(ProfileAchievementsFlowState) _then) = _$ProfileAchievementsFlowStateCopyWithImpl;
@useResult
$Res call({
 Achievement? preview
});


$AchievementCopyWith<$Res>? get preview;

}
/// @nodoc
class _$ProfileAchievementsFlowStateCopyWithImpl<$Res>
    implements $ProfileAchievementsFlowStateCopyWith<$Res> {
  _$ProfileAchievementsFlowStateCopyWithImpl(this._self, this._then);

  final ProfileAchievementsFlowState _self;
  final $Res Function(ProfileAchievementsFlowState) _then;

/// Create a copy of ProfileAchievementsFlowState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? preview = freezed,}) {
  return _then(ProfileAchievementsFlowState(
preview: freezed == preview ? _self.preview : preview // ignore: cast_nullable_to_non_nullable
as Achievement?,
  ));
}
/// Create a copy of ProfileAchievementsFlowState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AchievementCopyWith<$Res>? get preview {
    if (_self.preview == null) {
    return null;
  }

  return $AchievementCopyWith<$Res>(_self.preview!, (value) {
    return _then(_self.copyWith(preview: value));
  });
}
}


/// Adds pattern-matching-related methods to [ProfileAchievementsFlowState].
extension ProfileAchievementsFlowStatePatterns on ProfileAchievementsFlowState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProfileAchievementsFlowState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProfileAchievementsFlowState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProfileAchievementsFlowState value)  $default,){
final _that = this;
switch (_that) {
case _ProfileAchievementsFlowState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProfileAchievementsFlowState value)?  $default,){
final _that = this;
switch (_that) {
case _ProfileAchievementsFlowState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Achievement? preview)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProfileAchievementsFlowState() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Achievement? preview)  $default,) {final _that = this;
switch (_that) {
case _ProfileAchievementsFlowState():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Achievement? preview)?  $default,) {final _that = this;
switch (_that) {
case _ProfileAchievementsFlowState() when $default != null:
return $default(_that.preview);case _:
  return null;

}
}

}

/// @nodoc


class _ProfileAchievementsFlowState implements ProfileAchievementsFlowState {
  const _ProfileAchievementsFlowState({this.preview});
  

/// The achievement whose preview is open: the summary the list loaded, so
/// the preview needs no second request and the repository stays stateless.
@override final  Achievement? preview;

/// Create a copy of ProfileAchievementsFlowState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProfileAchievementsFlowStateCopyWith<_ProfileAchievementsFlowState> get copyWith => __$ProfileAchievementsFlowStateCopyWithImpl<_ProfileAchievementsFlowState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProfileAchievementsFlowState&&(identical(other.preview, preview) || other.preview == preview));
}


@override
int get hashCode {
    return Object.hash(runtimeType,preview);
}

@override
String toString() {
    return 'ProfileAchievementsFlowState(preview: $preview)';
}


}

/// @nodoc
abstract mixin class _$ProfileAchievementsFlowStateCopyWith<$Res> implements $ProfileAchievementsFlowStateCopyWith<$Res> {
  factory _$ProfileAchievementsFlowStateCopyWith(_ProfileAchievementsFlowState value, $Res Function(_ProfileAchievementsFlowState) _then) = __$ProfileAchievementsFlowStateCopyWithImpl;
@override @useResult
$Res call({
 Achievement? preview
});


@override $AchievementCopyWith<$Res>? get preview;

}
/// @nodoc
class __$ProfileAchievementsFlowStateCopyWithImpl<$Res>
    implements _$ProfileAchievementsFlowStateCopyWith<$Res> {
  __$ProfileAchievementsFlowStateCopyWithImpl(this._self, this._then);

  final _ProfileAchievementsFlowState _self;
  final $Res Function(_ProfileAchievementsFlowState) _then;

/// Create a copy of ProfileAchievementsFlowState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? preview = freezed,}) {
  return _then(_ProfileAchievementsFlowState(
preview: freezed == preview ? _self.preview : preview // ignore: cast_nullable_to_non_nullable
as Achievement?,
  ));
}

/// Create a copy of ProfileAchievementsFlowState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AchievementCopyWith<$Res>? get preview {
    if (_self.preview == null) {
    return null;
  }

  return $AchievementCopyWith<$Res>(_self.preview!, (value) {
    return _then(_self.copyWith(preview: value));
  });
}
}

// dart format on
