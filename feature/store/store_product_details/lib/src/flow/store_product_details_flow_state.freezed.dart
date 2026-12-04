// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'store_product_details_flow_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$StoreProductDetailsFlowState {

/// The product the flow opened on; the flow starts from the id alone (plan 01 §4.4).
 ProductId get productId;
/// Create a copy of StoreProductDetailsFlowState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StoreProductDetailsFlowStateCopyWith<StoreProductDetailsFlowState> get copyWith => _$StoreProductDetailsFlowStateCopyWithImpl<StoreProductDetailsFlowState>(this as StoreProductDetailsFlowState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as StoreProductDetailsFlowState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StoreProductDetailsFlowState&&(identical(other.productId, _this.productId) || other.productId == _this.productId));
}


@override
int get hashCode {
  final _this = this as StoreProductDetailsFlowState;
  return Object.hash(runtimeType,_this.productId);
}

@override
String toString() {
  final _this = this as StoreProductDetailsFlowState;
  return 'StoreProductDetailsFlowState(productId: ${_this.productId})';
}


}

/// @nodoc
abstract mixin class $StoreProductDetailsFlowStateCopyWith<$Res>  {
  factory $StoreProductDetailsFlowStateCopyWith(StoreProductDetailsFlowState value, $Res Function(StoreProductDetailsFlowState) _then) = _$StoreProductDetailsFlowStateCopyWithImpl;
@useResult
$Res call({
 ProductId productId
});




}
/// @nodoc
class _$StoreProductDetailsFlowStateCopyWithImpl<$Res>
    implements $StoreProductDetailsFlowStateCopyWith<$Res> {
  _$StoreProductDetailsFlowStateCopyWithImpl(this._self, this._then);

  final StoreProductDetailsFlowState _self;
  final $Res Function(StoreProductDetailsFlowState) _then;

/// Create a copy of StoreProductDetailsFlowState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? productId = null,}) {
  return _then(StoreProductDetailsFlowState(
productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as ProductId,
  ));
}

}


/// Adds pattern-matching-related methods to [StoreProductDetailsFlowState].
extension StoreProductDetailsFlowStatePatterns on StoreProductDetailsFlowState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StoreProductDetailsFlowState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StoreProductDetailsFlowState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StoreProductDetailsFlowState value)  $default,){
final _that = this;
switch (_that) {
case _StoreProductDetailsFlowState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StoreProductDetailsFlowState value)?  $default,){
final _that = this;
switch (_that) {
case _StoreProductDetailsFlowState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ProductId productId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StoreProductDetailsFlowState() when $default != null:
return $default(_that.productId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ProductId productId)  $default,) {final _that = this;
switch (_that) {
case _StoreProductDetailsFlowState():
return $default(_that.productId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ProductId productId)?  $default,) {final _that = this;
switch (_that) {
case _StoreProductDetailsFlowState() when $default != null:
return $default(_that.productId);case _:
  return null;

}
}

}

/// @nodoc


class _StoreProductDetailsFlowState implements StoreProductDetailsFlowState {
  const _StoreProductDetailsFlowState({required this.productId});
  

/// The product the flow opened on; the flow starts from the id alone (plan 01 §4.4).
@override final  ProductId productId;

/// Create a copy of StoreProductDetailsFlowState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StoreProductDetailsFlowStateCopyWith<_StoreProductDetailsFlowState> get copyWith => __$StoreProductDetailsFlowStateCopyWithImpl<_StoreProductDetailsFlowState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StoreProductDetailsFlowState&&(identical(other.productId, productId) || other.productId == productId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,productId);
}

@override
String toString() {
    return 'StoreProductDetailsFlowState(productId: $productId)';
}


}

/// @nodoc
abstract mixin class _$StoreProductDetailsFlowStateCopyWith<$Res> implements $StoreProductDetailsFlowStateCopyWith<$Res> {
  factory _$StoreProductDetailsFlowStateCopyWith(_StoreProductDetailsFlowState value, $Res Function(_StoreProductDetailsFlowState) _then) = __$StoreProductDetailsFlowStateCopyWithImpl;
@override @useResult
$Res call({
 ProductId productId
});




}
/// @nodoc
class __$StoreProductDetailsFlowStateCopyWithImpl<$Res>
    implements _$StoreProductDetailsFlowStateCopyWith<$Res> {
  __$StoreProductDetailsFlowStateCopyWithImpl(this._self, this._then);

  final _StoreProductDetailsFlowState _self;
  final $Res Function(_StoreProductDetailsFlowState) _then;

/// Create a copy of StoreProductDetailsFlowState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? productId = null,}) {
  return _then(_StoreProductDetailsFlowState(
productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as ProductId,
  ));
}


}

// dart format on
