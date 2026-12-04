// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'store_catalog_flow_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$StoreCatalogFlowState {

/// The product whose preview is open: the summary the list loaded, so
/// the preview needs no second request and the repository stays stateless.
 Product? get preview;
/// Create a copy of StoreCatalogFlowState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StoreCatalogFlowStateCopyWith<StoreCatalogFlowState> get copyWith => _$StoreCatalogFlowStateCopyWithImpl<StoreCatalogFlowState>(this as StoreCatalogFlowState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as StoreCatalogFlowState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StoreCatalogFlowState&&(identical(other.preview, _this.preview) || other.preview == _this.preview));
}


@override
int get hashCode {
  final _this = this as StoreCatalogFlowState;
  return Object.hash(runtimeType,_this.preview);
}

@override
String toString() {
  final _this = this as StoreCatalogFlowState;
  return 'StoreCatalogFlowState(preview: ${_this.preview})';
}


}

/// @nodoc
abstract mixin class $StoreCatalogFlowStateCopyWith<$Res>  {
  factory $StoreCatalogFlowStateCopyWith(StoreCatalogFlowState value, $Res Function(StoreCatalogFlowState) _then) = _$StoreCatalogFlowStateCopyWithImpl;
@useResult
$Res call({
 Product? preview
});


$ProductCopyWith<$Res>? get preview;

}
/// @nodoc
class _$StoreCatalogFlowStateCopyWithImpl<$Res>
    implements $StoreCatalogFlowStateCopyWith<$Res> {
  _$StoreCatalogFlowStateCopyWithImpl(this._self, this._then);

  final StoreCatalogFlowState _self;
  final $Res Function(StoreCatalogFlowState) _then;

/// Create a copy of StoreCatalogFlowState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? preview = freezed,}) {
  return _then(StoreCatalogFlowState(
preview: freezed == preview ? _self.preview : preview // ignore: cast_nullable_to_non_nullable
as Product?,
  ));
}
/// Create a copy of StoreCatalogFlowState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProductCopyWith<$Res>? get preview {
    if (_self.preview == null) {
    return null;
  }

  return $ProductCopyWith<$Res>(_self.preview!, (value) {
    return _then(_self.copyWith(preview: value));
  });
}
}


/// Adds pattern-matching-related methods to [StoreCatalogFlowState].
extension StoreCatalogFlowStatePatterns on StoreCatalogFlowState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StoreCatalogFlowState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StoreCatalogFlowState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StoreCatalogFlowState value)  $default,){
final _that = this;
switch (_that) {
case _StoreCatalogFlowState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StoreCatalogFlowState value)?  $default,){
final _that = this;
switch (_that) {
case _StoreCatalogFlowState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Product? preview)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StoreCatalogFlowState() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Product? preview)  $default,) {final _that = this;
switch (_that) {
case _StoreCatalogFlowState():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Product? preview)?  $default,) {final _that = this;
switch (_that) {
case _StoreCatalogFlowState() when $default != null:
return $default(_that.preview);case _:
  return null;

}
}

}

/// @nodoc


class _StoreCatalogFlowState implements StoreCatalogFlowState {
  const _StoreCatalogFlowState({this.preview});
  

/// The product whose preview is open: the summary the list loaded, so
/// the preview needs no second request and the repository stays stateless.
@override final  Product? preview;

/// Create a copy of StoreCatalogFlowState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StoreCatalogFlowStateCopyWith<_StoreCatalogFlowState> get copyWith => __$StoreCatalogFlowStateCopyWithImpl<_StoreCatalogFlowState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StoreCatalogFlowState&&(identical(other.preview, preview) || other.preview == preview));
}


@override
int get hashCode {
    return Object.hash(runtimeType,preview);
}

@override
String toString() {
    return 'StoreCatalogFlowState(preview: $preview)';
}


}

/// @nodoc
abstract mixin class _$StoreCatalogFlowStateCopyWith<$Res> implements $StoreCatalogFlowStateCopyWith<$Res> {
  factory _$StoreCatalogFlowStateCopyWith(_StoreCatalogFlowState value, $Res Function(_StoreCatalogFlowState) _then) = __$StoreCatalogFlowStateCopyWithImpl;
@override @useResult
$Res call({
 Product? preview
});


@override $ProductCopyWith<$Res>? get preview;

}
/// @nodoc
class __$StoreCatalogFlowStateCopyWithImpl<$Res>
    implements _$StoreCatalogFlowStateCopyWith<$Res> {
  __$StoreCatalogFlowStateCopyWithImpl(this._self, this._then);

  final _StoreCatalogFlowState _self;
  final $Res Function(_StoreCatalogFlowState) _then;

/// Create a copy of StoreCatalogFlowState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? preview = freezed,}) {
  return _then(_StoreCatalogFlowState(
preview: freezed == preview ? _self.preview : preview // ignore: cast_nullable_to_non_nullable
as Product?,
  ));
}

/// Create a copy of StoreCatalogFlowState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProductCopyWith<$Res>? get preview {
    if (_self.preview == null) {
    return null;
  }

  return $ProductCopyWith<$Res>(_self.preview!, (value) {
    return _then(_self.copyWith(preview: value));
  });
}
}

// dart format on
