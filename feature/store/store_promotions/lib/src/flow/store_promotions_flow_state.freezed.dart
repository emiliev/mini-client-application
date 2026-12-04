// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'store_promotions_flow_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$StorePromotionsFlowState {

/// The promotion whose preview is open: the summary the list loaded, so
/// the preview needs no second request and the repository stays stateless.
 Promotion? get preview;
/// Create a copy of StorePromotionsFlowState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StorePromotionsFlowStateCopyWith<StorePromotionsFlowState> get copyWith => _$StorePromotionsFlowStateCopyWithImpl<StorePromotionsFlowState>(this as StorePromotionsFlowState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as StorePromotionsFlowState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StorePromotionsFlowState&&(identical(other.preview, _this.preview) || other.preview == _this.preview));
}


@override
int get hashCode {
  final _this = this as StorePromotionsFlowState;
  return Object.hash(runtimeType,_this.preview);
}

@override
String toString() {
  final _this = this as StorePromotionsFlowState;
  return 'StorePromotionsFlowState(preview: ${_this.preview})';
}


}

/// @nodoc
abstract mixin class $StorePromotionsFlowStateCopyWith<$Res>  {
  factory $StorePromotionsFlowStateCopyWith(StorePromotionsFlowState value, $Res Function(StorePromotionsFlowState) _then) = _$StorePromotionsFlowStateCopyWithImpl;
@useResult
$Res call({
 Promotion? preview
});


$PromotionCopyWith<$Res>? get preview;

}
/// @nodoc
class _$StorePromotionsFlowStateCopyWithImpl<$Res>
    implements $StorePromotionsFlowStateCopyWith<$Res> {
  _$StorePromotionsFlowStateCopyWithImpl(this._self, this._then);

  final StorePromotionsFlowState _self;
  final $Res Function(StorePromotionsFlowState) _then;

/// Create a copy of StorePromotionsFlowState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? preview = freezed,}) {
  return _then(StorePromotionsFlowState(
preview: freezed == preview ? _self.preview : preview // ignore: cast_nullable_to_non_nullable
as Promotion?,
  ));
}
/// Create a copy of StorePromotionsFlowState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PromotionCopyWith<$Res>? get preview {
    if (_self.preview == null) {
    return null;
  }

  return $PromotionCopyWith<$Res>(_self.preview!, (value) {
    return _then(_self.copyWith(preview: value));
  });
}
}


/// Adds pattern-matching-related methods to [StorePromotionsFlowState].
extension StorePromotionsFlowStatePatterns on StorePromotionsFlowState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StorePromotionsFlowState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StorePromotionsFlowState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StorePromotionsFlowState value)  $default,){
final _that = this;
switch (_that) {
case _StorePromotionsFlowState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StorePromotionsFlowState value)?  $default,){
final _that = this;
switch (_that) {
case _StorePromotionsFlowState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Promotion? preview)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StorePromotionsFlowState() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Promotion? preview)  $default,) {final _that = this;
switch (_that) {
case _StorePromotionsFlowState():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Promotion? preview)?  $default,) {final _that = this;
switch (_that) {
case _StorePromotionsFlowState() when $default != null:
return $default(_that.preview);case _:
  return null;

}
}

}

/// @nodoc


class _StorePromotionsFlowState implements StorePromotionsFlowState {
  const _StorePromotionsFlowState({this.preview});
  

/// The promotion whose preview is open: the summary the list loaded, so
/// the preview needs no second request and the repository stays stateless.
@override final  Promotion? preview;

/// Create a copy of StorePromotionsFlowState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StorePromotionsFlowStateCopyWith<_StorePromotionsFlowState> get copyWith => __$StorePromotionsFlowStateCopyWithImpl<_StorePromotionsFlowState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StorePromotionsFlowState&&(identical(other.preview, preview) || other.preview == preview));
}


@override
int get hashCode {
    return Object.hash(runtimeType,preview);
}

@override
String toString() {
    return 'StorePromotionsFlowState(preview: $preview)';
}


}

/// @nodoc
abstract mixin class _$StorePromotionsFlowStateCopyWith<$Res> implements $StorePromotionsFlowStateCopyWith<$Res> {
  factory _$StorePromotionsFlowStateCopyWith(_StorePromotionsFlowState value, $Res Function(_StorePromotionsFlowState) _then) = __$StorePromotionsFlowStateCopyWithImpl;
@override @useResult
$Res call({
 Promotion? preview
});


@override $PromotionCopyWith<$Res>? get preview;

}
/// @nodoc
class __$StorePromotionsFlowStateCopyWithImpl<$Res>
    implements _$StorePromotionsFlowStateCopyWith<$Res> {
  __$StorePromotionsFlowStateCopyWithImpl(this._self, this._then);

  final _StorePromotionsFlowState _self;
  final $Res Function(_StorePromotionsFlowState) _then;

/// Create a copy of StorePromotionsFlowState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? preview = freezed,}) {
  return _then(_StorePromotionsFlowState(
preview: freezed == preview ? _self.preview : preview // ignore: cast_nullable_to_non_nullable
as Promotion?,
  ));
}

/// Create a copy of StorePromotionsFlowState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PromotionCopyWith<$Res>? get preview {
    if (_self.preview == null) {
    return null;
  }

  return $PromotionCopyWith<$Res>(_self.preview!, (value) {
    return _then(_self.copyWith(preview: value));
  });
}
}

// dart format on
