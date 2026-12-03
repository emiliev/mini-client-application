// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'profile_avatar_picker_flow_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProfileAvatarPickerFlowState {

/// The avatar the flow opened on; the flow starts from the id alone (plan 01 §4.4).
 AvatarId get avatarId;
/// Create a copy of ProfileAvatarPickerFlowState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProfileAvatarPickerFlowStateCopyWith<ProfileAvatarPickerFlowState> get copyWith => _$ProfileAvatarPickerFlowStateCopyWithImpl<ProfileAvatarPickerFlowState>(this as ProfileAvatarPickerFlowState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ProfileAvatarPickerFlowState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProfileAvatarPickerFlowState&&(identical(other.avatarId, _this.avatarId) || other.avatarId == _this.avatarId));
}


@override
int get hashCode {
  final _this = this as ProfileAvatarPickerFlowState;
  return Object.hash(runtimeType,_this.avatarId);
}

@override
String toString() {
  final _this = this as ProfileAvatarPickerFlowState;
  return 'ProfileAvatarPickerFlowState(avatarId: ${_this.avatarId})';
}


}

/// @nodoc
abstract mixin class $ProfileAvatarPickerFlowStateCopyWith<$Res>  {
  factory $ProfileAvatarPickerFlowStateCopyWith(ProfileAvatarPickerFlowState value, $Res Function(ProfileAvatarPickerFlowState) _then) = _$ProfileAvatarPickerFlowStateCopyWithImpl;
@useResult
$Res call({
 AvatarId avatarId
});




}
/// @nodoc
class _$ProfileAvatarPickerFlowStateCopyWithImpl<$Res>
    implements $ProfileAvatarPickerFlowStateCopyWith<$Res> {
  _$ProfileAvatarPickerFlowStateCopyWithImpl(this._self, this._then);

  final ProfileAvatarPickerFlowState _self;
  final $Res Function(ProfileAvatarPickerFlowState) _then;

/// Create a copy of ProfileAvatarPickerFlowState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? avatarId = null,}) {
  return _then(ProfileAvatarPickerFlowState(
avatarId: null == avatarId ? _self.avatarId : avatarId // ignore: cast_nullable_to_non_nullable
as AvatarId,
  ));
}

}


/// Adds pattern-matching-related methods to [ProfileAvatarPickerFlowState].
extension ProfileAvatarPickerFlowStatePatterns on ProfileAvatarPickerFlowState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProfileAvatarPickerFlowState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProfileAvatarPickerFlowState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProfileAvatarPickerFlowState value)  $default,){
final _that = this;
switch (_that) {
case _ProfileAvatarPickerFlowState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProfileAvatarPickerFlowState value)?  $default,){
final _that = this;
switch (_that) {
case _ProfileAvatarPickerFlowState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( AvatarId avatarId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProfileAvatarPickerFlowState() when $default != null:
return $default(_that.avatarId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( AvatarId avatarId)  $default,) {final _that = this;
switch (_that) {
case _ProfileAvatarPickerFlowState():
return $default(_that.avatarId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( AvatarId avatarId)?  $default,) {final _that = this;
switch (_that) {
case _ProfileAvatarPickerFlowState() when $default != null:
return $default(_that.avatarId);case _:
  return null;

}
}

}

/// @nodoc


class _ProfileAvatarPickerFlowState implements ProfileAvatarPickerFlowState {
  const _ProfileAvatarPickerFlowState({required this.avatarId});
  

/// The avatar the flow opened on; the flow starts from the id alone (plan 01 §4.4).
@override final  AvatarId avatarId;

/// Create a copy of ProfileAvatarPickerFlowState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProfileAvatarPickerFlowStateCopyWith<_ProfileAvatarPickerFlowState> get copyWith => __$ProfileAvatarPickerFlowStateCopyWithImpl<_ProfileAvatarPickerFlowState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProfileAvatarPickerFlowState&&(identical(other.avatarId, avatarId) || other.avatarId == avatarId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,avatarId);
}

@override
String toString() {
    return 'ProfileAvatarPickerFlowState(avatarId: $avatarId)';
}


}

/// @nodoc
abstract mixin class _$ProfileAvatarPickerFlowStateCopyWith<$Res> implements $ProfileAvatarPickerFlowStateCopyWith<$Res> {
  factory _$ProfileAvatarPickerFlowStateCopyWith(_ProfileAvatarPickerFlowState value, $Res Function(_ProfileAvatarPickerFlowState) _then) = __$ProfileAvatarPickerFlowStateCopyWithImpl;
@override @useResult
$Res call({
 AvatarId avatarId
});




}
/// @nodoc
class __$ProfileAvatarPickerFlowStateCopyWithImpl<$Res>
    implements _$ProfileAvatarPickerFlowStateCopyWith<$Res> {
  __$ProfileAvatarPickerFlowStateCopyWithImpl(this._self, this._then);

  final _ProfileAvatarPickerFlowState _self;
  final $Res Function(_ProfileAvatarPickerFlowState) _then;

/// Create a copy of ProfileAvatarPickerFlowState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? avatarId = null,}) {
  return _then(_ProfileAvatarPickerFlowState(
avatarId: null == avatarId ? _self.avatarId : avatarId // ignore: cast_nullable_to_non_nullable
as AvatarId,
  ));
}


}

// dart format on
