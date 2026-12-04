// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'store_checkout_flow_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$StoreCheckoutFlowState {

/// The deepest open step page (0 to 2). The bloc mirrors the wizard's step here.
 int get step;
/// Create a copy of StoreCheckoutFlowState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StoreCheckoutFlowStateCopyWith<StoreCheckoutFlowState> get copyWith => _$StoreCheckoutFlowStateCopyWithImpl<StoreCheckoutFlowState>(this as StoreCheckoutFlowState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as StoreCheckoutFlowState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StoreCheckoutFlowState&&(identical(other.step, _this.step) || other.step == _this.step));
}


@override
int get hashCode {
  final _this = this as StoreCheckoutFlowState;
  return Object.hash(runtimeType,_this.step);
}

@override
String toString() {
  final _this = this as StoreCheckoutFlowState;
  return 'StoreCheckoutFlowState(step: ${_this.step})';
}


}

/// @nodoc
abstract mixin class $StoreCheckoutFlowStateCopyWith<$Res>  {
  factory $StoreCheckoutFlowStateCopyWith(StoreCheckoutFlowState value, $Res Function(StoreCheckoutFlowState) _then) = _$StoreCheckoutFlowStateCopyWithImpl;
@useResult
$Res call({
 int step
});




}
/// @nodoc
class _$StoreCheckoutFlowStateCopyWithImpl<$Res>
    implements $StoreCheckoutFlowStateCopyWith<$Res> {
  _$StoreCheckoutFlowStateCopyWithImpl(this._self, this._then);

  final StoreCheckoutFlowState _self;
  final $Res Function(StoreCheckoutFlowState) _then;

/// Create a copy of StoreCheckoutFlowState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? step = null,}) {
  return _then(StoreCheckoutFlowState(
step: null == step ? _self.step : step // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [StoreCheckoutFlowState].
extension StoreCheckoutFlowStatePatterns on StoreCheckoutFlowState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StoreCheckoutFlowState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StoreCheckoutFlowState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StoreCheckoutFlowState value)  $default,){
final _that = this;
switch (_that) {
case _StoreCheckoutFlowState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StoreCheckoutFlowState value)?  $default,){
final _that = this;
switch (_that) {
case _StoreCheckoutFlowState() when $default != null:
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
case _StoreCheckoutFlowState() when $default != null:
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
case _StoreCheckoutFlowState():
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
case _StoreCheckoutFlowState() when $default != null:
return $default(_that.step);case _:
  return null;

}
}

}

/// @nodoc


class _StoreCheckoutFlowState implements StoreCheckoutFlowState {
  const _StoreCheckoutFlowState({this.step = 0});
  

/// The deepest open step page (0 to 2). The bloc mirrors the wizard's step here.
@override@JsonKey() final  int step;

/// Create a copy of StoreCheckoutFlowState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StoreCheckoutFlowStateCopyWith<_StoreCheckoutFlowState> get copyWith => __$StoreCheckoutFlowStateCopyWithImpl<_StoreCheckoutFlowState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StoreCheckoutFlowState&&(identical(other.step, step) || other.step == step));
}


@override
int get hashCode {
    return Object.hash(runtimeType,step);
}

@override
String toString() {
    return 'StoreCheckoutFlowState(step: $step)';
}


}

/// @nodoc
abstract mixin class _$StoreCheckoutFlowStateCopyWith<$Res> implements $StoreCheckoutFlowStateCopyWith<$Res> {
  factory _$StoreCheckoutFlowStateCopyWith(_StoreCheckoutFlowState value, $Res Function(_StoreCheckoutFlowState) _then) = __$StoreCheckoutFlowStateCopyWithImpl;
@override @useResult
$Res call({
 int step
});




}
/// @nodoc
class __$StoreCheckoutFlowStateCopyWithImpl<$Res>
    implements _$StoreCheckoutFlowStateCopyWith<$Res> {
  __$StoreCheckoutFlowStateCopyWithImpl(this._self, this._then);

  final _StoreCheckoutFlowState _self;
  final $Res Function(_StoreCheckoutFlowState) _then;

/// Create a copy of StoreCheckoutFlowState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? step = null,}) {
  return _then(_StoreCheckoutFlowState(
step: null == step ? _self.step : step // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
