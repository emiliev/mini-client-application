// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'store_order_details_flow_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$StoreOrderDetailsFlowState {

/// The purchase the flow opened on; the flow starts from the id alone (plan 01 §4.4).
 PurchaseId get purchaseId;
/// Create a copy of StoreOrderDetailsFlowState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StoreOrderDetailsFlowStateCopyWith<StoreOrderDetailsFlowState> get copyWith => _$StoreOrderDetailsFlowStateCopyWithImpl<StoreOrderDetailsFlowState>(this as StoreOrderDetailsFlowState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as StoreOrderDetailsFlowState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StoreOrderDetailsFlowState&&(identical(other.purchaseId, _this.purchaseId) || other.purchaseId == _this.purchaseId));
}


@override
int get hashCode {
  final _this = this as StoreOrderDetailsFlowState;
  return Object.hash(runtimeType,_this.purchaseId);
}

@override
String toString() {
  final _this = this as StoreOrderDetailsFlowState;
  return 'StoreOrderDetailsFlowState(purchaseId: ${_this.purchaseId})';
}


}

/// @nodoc
abstract mixin class $StoreOrderDetailsFlowStateCopyWith<$Res>  {
  factory $StoreOrderDetailsFlowStateCopyWith(StoreOrderDetailsFlowState value, $Res Function(StoreOrderDetailsFlowState) _then) = _$StoreOrderDetailsFlowStateCopyWithImpl;
@useResult
$Res call({
 PurchaseId purchaseId
});




}
/// @nodoc
class _$StoreOrderDetailsFlowStateCopyWithImpl<$Res>
    implements $StoreOrderDetailsFlowStateCopyWith<$Res> {
  _$StoreOrderDetailsFlowStateCopyWithImpl(this._self, this._then);

  final StoreOrderDetailsFlowState _self;
  final $Res Function(StoreOrderDetailsFlowState) _then;

/// Create a copy of StoreOrderDetailsFlowState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? purchaseId = null,}) {
  return _then(StoreOrderDetailsFlowState(
purchaseId: null == purchaseId ? _self.purchaseId : purchaseId // ignore: cast_nullable_to_non_nullable
as PurchaseId,
  ));
}

}


/// Adds pattern-matching-related methods to [StoreOrderDetailsFlowState].
extension StoreOrderDetailsFlowStatePatterns on StoreOrderDetailsFlowState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StoreOrderDetailsFlowState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StoreOrderDetailsFlowState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StoreOrderDetailsFlowState value)  $default,){
final _that = this;
switch (_that) {
case _StoreOrderDetailsFlowState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StoreOrderDetailsFlowState value)?  $default,){
final _that = this;
switch (_that) {
case _StoreOrderDetailsFlowState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( PurchaseId purchaseId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StoreOrderDetailsFlowState() when $default != null:
return $default(_that.purchaseId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( PurchaseId purchaseId)  $default,) {final _that = this;
switch (_that) {
case _StoreOrderDetailsFlowState():
return $default(_that.purchaseId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( PurchaseId purchaseId)?  $default,) {final _that = this;
switch (_that) {
case _StoreOrderDetailsFlowState() when $default != null:
return $default(_that.purchaseId);case _:
  return null;

}
}

}

/// @nodoc


class _StoreOrderDetailsFlowState implements StoreOrderDetailsFlowState {
  const _StoreOrderDetailsFlowState({required this.purchaseId});
  

/// The purchase the flow opened on; the flow starts from the id alone (plan 01 §4.4).
@override final  PurchaseId purchaseId;

/// Create a copy of StoreOrderDetailsFlowState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StoreOrderDetailsFlowStateCopyWith<_StoreOrderDetailsFlowState> get copyWith => __$StoreOrderDetailsFlowStateCopyWithImpl<_StoreOrderDetailsFlowState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StoreOrderDetailsFlowState&&(identical(other.purchaseId, purchaseId) || other.purchaseId == purchaseId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,purchaseId);
}

@override
String toString() {
    return 'StoreOrderDetailsFlowState(purchaseId: $purchaseId)';
}


}

/// @nodoc
abstract mixin class _$StoreOrderDetailsFlowStateCopyWith<$Res> implements $StoreOrderDetailsFlowStateCopyWith<$Res> {
  factory _$StoreOrderDetailsFlowStateCopyWith(_StoreOrderDetailsFlowState value, $Res Function(_StoreOrderDetailsFlowState) _then) = __$StoreOrderDetailsFlowStateCopyWithImpl;
@override @useResult
$Res call({
 PurchaseId purchaseId
});




}
/// @nodoc
class __$StoreOrderDetailsFlowStateCopyWithImpl<$Res>
    implements _$StoreOrderDetailsFlowStateCopyWith<$Res> {
  __$StoreOrderDetailsFlowStateCopyWithImpl(this._self, this._then);

  final _StoreOrderDetailsFlowState _self;
  final $Res Function(_StoreOrderDetailsFlowState) _then;

/// Create a copy of StoreOrderDetailsFlowState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? purchaseId = null,}) {
  return _then(_StoreOrderDetailsFlowState(
purchaseId: null == purchaseId ? _self.purchaseId : purchaseId // ignore: cast_nullable_to_non_nullable
as PurchaseId,
  ));
}


}

// dart format on
