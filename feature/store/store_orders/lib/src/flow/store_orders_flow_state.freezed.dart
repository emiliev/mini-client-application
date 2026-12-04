// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'store_orders_flow_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$StoreOrdersFlowState {

/// The purchase whose preview is open: the summary the list loaded, so
/// the preview needs no second request and the repository stays stateless.
 Purchase? get preview;
/// Create a copy of StoreOrdersFlowState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StoreOrdersFlowStateCopyWith<StoreOrdersFlowState> get copyWith => _$StoreOrdersFlowStateCopyWithImpl<StoreOrdersFlowState>(this as StoreOrdersFlowState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as StoreOrdersFlowState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StoreOrdersFlowState&&(identical(other.preview, _this.preview) || other.preview == _this.preview));
}


@override
int get hashCode {
  final _this = this as StoreOrdersFlowState;
  return Object.hash(runtimeType,_this.preview);
}

@override
String toString() {
  final _this = this as StoreOrdersFlowState;
  return 'StoreOrdersFlowState(preview: ${_this.preview})';
}


}

/// @nodoc
abstract mixin class $StoreOrdersFlowStateCopyWith<$Res>  {
  factory $StoreOrdersFlowStateCopyWith(StoreOrdersFlowState value, $Res Function(StoreOrdersFlowState) _then) = _$StoreOrdersFlowStateCopyWithImpl;
@useResult
$Res call({
 Purchase? preview
});


$PurchaseCopyWith<$Res>? get preview;

}
/// @nodoc
class _$StoreOrdersFlowStateCopyWithImpl<$Res>
    implements $StoreOrdersFlowStateCopyWith<$Res> {
  _$StoreOrdersFlowStateCopyWithImpl(this._self, this._then);

  final StoreOrdersFlowState _self;
  final $Res Function(StoreOrdersFlowState) _then;

/// Create a copy of StoreOrdersFlowState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? preview = freezed,}) {
  return _then(StoreOrdersFlowState(
preview: freezed == preview ? _self.preview : preview // ignore: cast_nullable_to_non_nullable
as Purchase?,
  ));
}
/// Create a copy of StoreOrdersFlowState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PurchaseCopyWith<$Res>? get preview {
    if (_self.preview == null) {
    return null;
  }

  return $PurchaseCopyWith<$Res>(_self.preview!, (value) {
    return _then(_self.copyWith(preview: value));
  });
}
}


/// Adds pattern-matching-related methods to [StoreOrdersFlowState].
extension StoreOrdersFlowStatePatterns on StoreOrdersFlowState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StoreOrdersFlowState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StoreOrdersFlowState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StoreOrdersFlowState value)  $default,){
final _that = this;
switch (_that) {
case _StoreOrdersFlowState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StoreOrdersFlowState value)?  $default,){
final _that = this;
switch (_that) {
case _StoreOrdersFlowState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Purchase? preview)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StoreOrdersFlowState() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Purchase? preview)  $default,) {final _that = this;
switch (_that) {
case _StoreOrdersFlowState():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Purchase? preview)?  $default,) {final _that = this;
switch (_that) {
case _StoreOrdersFlowState() when $default != null:
return $default(_that.preview);case _:
  return null;

}
}

}

/// @nodoc


class _StoreOrdersFlowState implements StoreOrdersFlowState {
  const _StoreOrdersFlowState({this.preview});
  

/// The purchase whose preview is open: the summary the list loaded, so
/// the preview needs no second request and the repository stays stateless.
@override final  Purchase? preview;

/// Create a copy of StoreOrdersFlowState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StoreOrdersFlowStateCopyWith<_StoreOrdersFlowState> get copyWith => __$StoreOrdersFlowStateCopyWithImpl<_StoreOrdersFlowState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StoreOrdersFlowState&&(identical(other.preview, preview) || other.preview == preview));
}


@override
int get hashCode {
    return Object.hash(runtimeType,preview);
}

@override
String toString() {
    return 'StoreOrdersFlowState(preview: $preview)';
}


}

/// @nodoc
abstract mixin class _$StoreOrdersFlowStateCopyWith<$Res> implements $StoreOrdersFlowStateCopyWith<$Res> {
  factory _$StoreOrdersFlowStateCopyWith(_StoreOrdersFlowState value, $Res Function(_StoreOrdersFlowState) _then) = __$StoreOrdersFlowStateCopyWithImpl;
@override @useResult
$Res call({
 Purchase? preview
});


@override $PurchaseCopyWith<$Res>? get preview;

}
/// @nodoc
class __$StoreOrdersFlowStateCopyWithImpl<$Res>
    implements _$StoreOrdersFlowStateCopyWith<$Res> {
  __$StoreOrdersFlowStateCopyWithImpl(this._self, this._then);

  final _StoreOrdersFlowState _self;
  final $Res Function(_StoreOrdersFlowState) _then;

/// Create a copy of StoreOrdersFlowState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? preview = freezed,}) {
  return _then(_StoreOrdersFlowState(
preview: freezed == preview ? _self.preview : preview // ignore: cast_nullable_to_non_nullable
as Purchase?,
  ));
}

/// Create a copy of StoreOrdersFlowState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PurchaseCopyWith<$Res>? get preview {
    if (_self.preview == null) {
    return null;
  }

  return $PurchaseCopyWith<$Res>(_self.preview!, (value) {
    return _then(_self.copyWith(preview: value));
  });
}
}

// dart format on
