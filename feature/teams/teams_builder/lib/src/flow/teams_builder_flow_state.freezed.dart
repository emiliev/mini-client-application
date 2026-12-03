// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'teams_builder_flow_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TeamsBuilderFlowState {

/// The deepest open step page (0 to 2). The bloc mirrors the wizard's step here.
 int get step;
/// Create a copy of TeamsBuilderFlowState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TeamsBuilderFlowStateCopyWith<TeamsBuilderFlowState> get copyWith => _$TeamsBuilderFlowStateCopyWithImpl<TeamsBuilderFlowState>(this as TeamsBuilderFlowState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as TeamsBuilderFlowState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TeamsBuilderFlowState&&(identical(other.step, _this.step) || other.step == _this.step));
}


@override
int get hashCode {
  final _this = this as TeamsBuilderFlowState;
  return Object.hash(runtimeType,_this.step);
}

@override
String toString() {
  final _this = this as TeamsBuilderFlowState;
  return 'TeamsBuilderFlowState(step: ${_this.step})';
}


}

/// @nodoc
abstract mixin class $TeamsBuilderFlowStateCopyWith<$Res>  {
  factory $TeamsBuilderFlowStateCopyWith(TeamsBuilderFlowState value, $Res Function(TeamsBuilderFlowState) _then) = _$TeamsBuilderFlowStateCopyWithImpl;
@useResult
$Res call({
 int step
});




}
/// @nodoc
class _$TeamsBuilderFlowStateCopyWithImpl<$Res>
    implements $TeamsBuilderFlowStateCopyWith<$Res> {
  _$TeamsBuilderFlowStateCopyWithImpl(this._self, this._then);

  final TeamsBuilderFlowState _self;
  final $Res Function(TeamsBuilderFlowState) _then;

/// Create a copy of TeamsBuilderFlowState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? step = null,}) {
  return _then(TeamsBuilderFlowState(
step: null == step ? _self.step : step // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [TeamsBuilderFlowState].
extension TeamsBuilderFlowStatePatterns on TeamsBuilderFlowState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TeamsBuilderFlowState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TeamsBuilderFlowState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TeamsBuilderFlowState value)  $default,){
final _that = this;
switch (_that) {
case _TeamsBuilderFlowState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TeamsBuilderFlowState value)?  $default,){
final _that = this;
switch (_that) {
case _TeamsBuilderFlowState() when $default != null:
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
case _TeamsBuilderFlowState() when $default != null:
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
case _TeamsBuilderFlowState():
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
case _TeamsBuilderFlowState() when $default != null:
return $default(_that.step);case _:
  return null;

}
}

}

/// @nodoc


class _TeamsBuilderFlowState implements TeamsBuilderFlowState {
  const _TeamsBuilderFlowState({this.step = 0});
  

/// The deepest open step page (0 to 2). The bloc mirrors the wizard's step here.
@override@JsonKey() final  int step;

/// Create a copy of TeamsBuilderFlowState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TeamsBuilderFlowStateCopyWith<_TeamsBuilderFlowState> get copyWith => __$TeamsBuilderFlowStateCopyWithImpl<_TeamsBuilderFlowState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TeamsBuilderFlowState&&(identical(other.step, step) || other.step == step));
}


@override
int get hashCode {
    return Object.hash(runtimeType,step);
}

@override
String toString() {
    return 'TeamsBuilderFlowState(step: $step)';
}


}

/// @nodoc
abstract mixin class _$TeamsBuilderFlowStateCopyWith<$Res> implements $TeamsBuilderFlowStateCopyWith<$Res> {
  factory _$TeamsBuilderFlowStateCopyWith(_TeamsBuilderFlowState value, $Res Function(_TeamsBuilderFlowState) _then) = __$TeamsBuilderFlowStateCopyWithImpl;
@override @useResult
$Res call({
 int step
});




}
/// @nodoc
class __$TeamsBuilderFlowStateCopyWithImpl<$Res>
    implements _$TeamsBuilderFlowStateCopyWith<$Res> {
  __$TeamsBuilderFlowStateCopyWithImpl(this._self, this._then);

  final _TeamsBuilderFlowState _self;
  final $Res Function(_TeamsBuilderFlowState) _then;

/// Create a copy of TeamsBuilderFlowState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? step = null,}) {
  return _then(_TeamsBuilderFlowState(
step: null == step ? _self.step : step // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
