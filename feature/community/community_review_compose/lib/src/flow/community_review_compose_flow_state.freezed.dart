// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'community_review_compose_flow_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CommunityReviewComposeFlowState {

/// The deepest open step page (0 to 2). The bloc mirrors the wizard's step here.
 int get step;
/// Create a copy of CommunityReviewComposeFlowState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CommunityReviewComposeFlowStateCopyWith<CommunityReviewComposeFlowState> get copyWith => _$CommunityReviewComposeFlowStateCopyWithImpl<CommunityReviewComposeFlowState>(this as CommunityReviewComposeFlowState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CommunityReviewComposeFlowState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CommunityReviewComposeFlowState&&(identical(other.step, _this.step) || other.step == _this.step));
}


@override
int get hashCode {
  final _this = this as CommunityReviewComposeFlowState;
  return Object.hash(runtimeType,_this.step);
}

@override
String toString() {
  final _this = this as CommunityReviewComposeFlowState;
  return 'CommunityReviewComposeFlowState(step: ${_this.step})';
}


}

/// @nodoc
abstract mixin class $CommunityReviewComposeFlowStateCopyWith<$Res>  {
  factory $CommunityReviewComposeFlowStateCopyWith(CommunityReviewComposeFlowState value, $Res Function(CommunityReviewComposeFlowState) _then) = _$CommunityReviewComposeFlowStateCopyWithImpl;
@useResult
$Res call({
 int step
});




}
/// @nodoc
class _$CommunityReviewComposeFlowStateCopyWithImpl<$Res>
    implements $CommunityReviewComposeFlowStateCopyWith<$Res> {
  _$CommunityReviewComposeFlowStateCopyWithImpl(this._self, this._then);

  final CommunityReviewComposeFlowState _self;
  final $Res Function(CommunityReviewComposeFlowState) _then;

/// Create a copy of CommunityReviewComposeFlowState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? step = null,}) {
  return _then(CommunityReviewComposeFlowState(
step: null == step ? _self.step : step // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [CommunityReviewComposeFlowState].
extension CommunityReviewComposeFlowStatePatterns on CommunityReviewComposeFlowState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CommunityReviewComposeFlowState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CommunityReviewComposeFlowState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CommunityReviewComposeFlowState value)  $default,){
final _that = this;
switch (_that) {
case _CommunityReviewComposeFlowState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CommunityReviewComposeFlowState value)?  $default,){
final _that = this;
switch (_that) {
case _CommunityReviewComposeFlowState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int step)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CommunityReviewComposeFlowState() when $default != null:
return $default(_that.step);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int step)  $default,) {final _that = this;
switch (_that) {
case _CommunityReviewComposeFlowState():
return $default(_that.step);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int step)?  $default,) {final _that = this;
switch (_that) {
case _CommunityReviewComposeFlowState() when $default != null:
return $default(_that.step);case _:
  return null;

}
}

}

/// @nodoc


class _CommunityReviewComposeFlowState implements CommunityReviewComposeFlowState {
  const _CommunityReviewComposeFlowState({this.step = 0});
  

/// The deepest open step page (0 to 2). The bloc mirrors the wizard's step here.
@override@JsonKey() final  int step;

/// Create a copy of CommunityReviewComposeFlowState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CommunityReviewComposeFlowStateCopyWith<_CommunityReviewComposeFlowState> get copyWith => __$CommunityReviewComposeFlowStateCopyWithImpl<_CommunityReviewComposeFlowState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CommunityReviewComposeFlowState&&(identical(other.step, step) || other.step == step));
}


@override
int get hashCode {
    return Object.hash(runtimeType,step);
}

@override
String toString() {
    return 'CommunityReviewComposeFlowState(step: $step)';
}


}

/// @nodoc
abstract mixin class _$CommunityReviewComposeFlowStateCopyWith<$Res> implements $CommunityReviewComposeFlowStateCopyWith<$Res> {
  factory _$CommunityReviewComposeFlowStateCopyWith(_CommunityReviewComposeFlowState value, $Res Function(_CommunityReviewComposeFlowState) _then) = __$CommunityReviewComposeFlowStateCopyWithImpl;
@override @useResult
$Res call({
 int step
});




}
/// @nodoc
class __$CommunityReviewComposeFlowStateCopyWithImpl<$Res>
    implements _$CommunityReviewComposeFlowStateCopyWith<$Res> {
  __$CommunityReviewComposeFlowStateCopyWithImpl(this._self, this._then);

  final _CommunityReviewComposeFlowState _self;
  final $Res Function(_CommunityReviewComposeFlowState) _then;

/// Create a copy of CommunityReviewComposeFlowState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? step = null,}) {
  return _then(_CommunityReviewComposeFlowState(
step: null == step ? _self.step : step // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
