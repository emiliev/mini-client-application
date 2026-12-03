// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stories_arcs_flow_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$StoriesArcsFlowState {

/// The arc whose preview is open: the summary the list loaded, so
/// the preview needs no second request and the repository stays stateless.
 Arc? get preview;
/// Create a copy of StoriesArcsFlowState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StoriesArcsFlowStateCopyWith<StoriesArcsFlowState> get copyWith => _$StoriesArcsFlowStateCopyWithImpl<StoriesArcsFlowState>(this as StoriesArcsFlowState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as StoriesArcsFlowState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StoriesArcsFlowState&&(identical(other.preview, _this.preview) || other.preview == _this.preview));
}


@override
int get hashCode {
  final _this = this as StoriesArcsFlowState;
  return Object.hash(runtimeType,_this.preview);
}

@override
String toString() {
  final _this = this as StoriesArcsFlowState;
  return 'StoriesArcsFlowState(preview: ${_this.preview})';
}


}

/// @nodoc
abstract mixin class $StoriesArcsFlowStateCopyWith<$Res>  {
  factory $StoriesArcsFlowStateCopyWith(StoriesArcsFlowState value, $Res Function(StoriesArcsFlowState) _then) = _$StoriesArcsFlowStateCopyWithImpl;
@useResult
$Res call({
 Arc? preview
});


$ArcCopyWith<$Res>? get preview;

}
/// @nodoc
class _$StoriesArcsFlowStateCopyWithImpl<$Res>
    implements $StoriesArcsFlowStateCopyWith<$Res> {
  _$StoriesArcsFlowStateCopyWithImpl(this._self, this._then);

  final StoriesArcsFlowState _self;
  final $Res Function(StoriesArcsFlowState) _then;

/// Create a copy of StoriesArcsFlowState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? preview = freezed,}) {
  return _then(StoriesArcsFlowState(
preview: freezed == preview ? _self.preview : preview // ignore: cast_nullable_to_non_nullable
as Arc?,
  ));
}
/// Create a copy of StoriesArcsFlowState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ArcCopyWith<$Res>? get preview {
    if (_self.preview == null) {
    return null;
  }

  return $ArcCopyWith<$Res>(_self.preview!, (value) {
    return _then(_self.copyWith(preview: value));
  });
}
}


/// Adds pattern-matching-related methods to [StoriesArcsFlowState].
extension StoriesArcsFlowStatePatterns on StoriesArcsFlowState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StoriesArcsFlowState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StoriesArcsFlowState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StoriesArcsFlowState value)  $default,){
final _that = this;
switch (_that) {
case _StoriesArcsFlowState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StoriesArcsFlowState value)?  $default,){
final _that = this;
switch (_that) {
case _StoriesArcsFlowState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Arc? preview)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StoriesArcsFlowState() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Arc? preview)  $default,) {final _that = this;
switch (_that) {
case _StoriesArcsFlowState():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Arc? preview)?  $default,) {final _that = this;
switch (_that) {
case _StoriesArcsFlowState() when $default != null:
return $default(_that.preview);case _:
  return null;

}
}

}

/// @nodoc


class _StoriesArcsFlowState implements StoriesArcsFlowState {
  const _StoriesArcsFlowState({this.preview});
  

/// The arc whose preview is open: the summary the list loaded, so
/// the preview needs no second request and the repository stays stateless.
@override final  Arc? preview;

/// Create a copy of StoriesArcsFlowState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StoriesArcsFlowStateCopyWith<_StoriesArcsFlowState> get copyWith => __$StoriesArcsFlowStateCopyWithImpl<_StoriesArcsFlowState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StoriesArcsFlowState&&(identical(other.preview, preview) || other.preview == preview));
}


@override
int get hashCode {
    return Object.hash(runtimeType,preview);
}

@override
String toString() {
    return 'StoriesArcsFlowState(preview: $preview)';
}


}

/// @nodoc
abstract mixin class _$StoriesArcsFlowStateCopyWith<$Res> implements $StoriesArcsFlowStateCopyWith<$Res> {
  factory _$StoriesArcsFlowStateCopyWith(_StoriesArcsFlowState value, $Res Function(_StoriesArcsFlowState) _then) = __$StoriesArcsFlowStateCopyWithImpl;
@override @useResult
$Res call({
 Arc? preview
});


@override $ArcCopyWith<$Res>? get preview;

}
/// @nodoc
class __$StoriesArcsFlowStateCopyWithImpl<$Res>
    implements _$StoriesArcsFlowStateCopyWith<$Res> {
  __$StoriesArcsFlowStateCopyWithImpl(this._self, this._then);

  final _StoriesArcsFlowState _self;
  final $Res Function(_StoriesArcsFlowState) _then;

/// Create a copy of StoriesArcsFlowState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? preview = freezed,}) {
  return _then(_StoriesArcsFlowState(
preview: freezed == preview ? _self.preview : preview // ignore: cast_nullable_to_non_nullable
as Arc?,
  ));
}

/// Create a copy of StoriesArcsFlowState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ArcCopyWith<$Res>? get preview {
    if (_self.preview == null) {
    return null;
  }

  return $ArcCopyWith<$Res>(_self.preview!, (value) {
    return _then(_self.copyWith(preview: value));
  });
}
}

// dart format on
