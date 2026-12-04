// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'community_reviews_flow_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CommunityReviewsFlowState {

/// The review whose preview is open: the summary the list loaded, so
/// the preview needs no second request and the repository stays stateless.
 Review? get preview;
/// Create a copy of CommunityReviewsFlowState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CommunityReviewsFlowStateCopyWith<CommunityReviewsFlowState> get copyWith => _$CommunityReviewsFlowStateCopyWithImpl<CommunityReviewsFlowState>(this as CommunityReviewsFlowState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CommunityReviewsFlowState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CommunityReviewsFlowState&&(identical(other.preview, _this.preview) || other.preview == _this.preview));
}


@override
int get hashCode {
  final _this = this as CommunityReviewsFlowState;
  return Object.hash(runtimeType,_this.preview);
}

@override
String toString() {
  final _this = this as CommunityReviewsFlowState;
  return 'CommunityReviewsFlowState(preview: ${_this.preview})';
}


}

/// @nodoc
abstract mixin class $CommunityReviewsFlowStateCopyWith<$Res>  {
  factory $CommunityReviewsFlowStateCopyWith(CommunityReviewsFlowState value, $Res Function(CommunityReviewsFlowState) _then) = _$CommunityReviewsFlowStateCopyWithImpl;
@useResult
$Res call({
 Review? preview
});


$ReviewCopyWith<$Res>? get preview;

}
/// @nodoc
class _$CommunityReviewsFlowStateCopyWithImpl<$Res>
    implements $CommunityReviewsFlowStateCopyWith<$Res> {
  _$CommunityReviewsFlowStateCopyWithImpl(this._self, this._then);

  final CommunityReviewsFlowState _self;
  final $Res Function(CommunityReviewsFlowState) _then;

/// Create a copy of CommunityReviewsFlowState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? preview = freezed,}) {
  return _then(CommunityReviewsFlowState(
preview: freezed == preview ? _self.preview : preview // ignore: cast_nullable_to_non_nullable
as Review?,
  ));
}
/// Create a copy of CommunityReviewsFlowState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReviewCopyWith<$Res>? get preview {
    if (_self.preview == null) {
    return null;
  }

  return $ReviewCopyWith<$Res>(_self.preview!, (value) {
    return _then(_self.copyWith(preview: value));
  });
}
}


/// Adds pattern-matching-related methods to [CommunityReviewsFlowState].
extension CommunityReviewsFlowStatePatterns on CommunityReviewsFlowState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CommunityReviewsFlowState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CommunityReviewsFlowState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CommunityReviewsFlowState value)  $default,){
final _that = this;
switch (_that) {
case _CommunityReviewsFlowState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CommunityReviewsFlowState value)?  $default,){
final _that = this;
switch (_that) {
case _CommunityReviewsFlowState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Review? preview)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CommunityReviewsFlowState() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Review? preview)  $default,) {final _that = this;
switch (_that) {
case _CommunityReviewsFlowState():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Review? preview)?  $default,) {final _that = this;
switch (_that) {
case _CommunityReviewsFlowState() when $default != null:
return $default(_that.preview);case _:
  return null;

}
}

}

/// @nodoc


class _CommunityReviewsFlowState implements CommunityReviewsFlowState {
  const _CommunityReviewsFlowState({this.preview});
  

/// The review whose preview is open: the summary the list loaded, so
/// the preview needs no second request and the repository stays stateless.
@override final  Review? preview;

/// Create a copy of CommunityReviewsFlowState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CommunityReviewsFlowStateCopyWith<_CommunityReviewsFlowState> get copyWith => __$CommunityReviewsFlowStateCopyWithImpl<_CommunityReviewsFlowState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CommunityReviewsFlowState&&(identical(other.preview, preview) || other.preview == preview));
}


@override
int get hashCode {
    return Object.hash(runtimeType,preview);
}

@override
String toString() {
    return 'CommunityReviewsFlowState(preview: $preview)';
}


}

/// @nodoc
abstract mixin class _$CommunityReviewsFlowStateCopyWith<$Res> implements $CommunityReviewsFlowStateCopyWith<$Res> {
  factory _$CommunityReviewsFlowStateCopyWith(_CommunityReviewsFlowState value, $Res Function(_CommunityReviewsFlowState) _then) = __$CommunityReviewsFlowStateCopyWithImpl;
@override @useResult
$Res call({
 Review? preview
});


@override $ReviewCopyWith<$Res>? get preview;

}
/// @nodoc
class __$CommunityReviewsFlowStateCopyWithImpl<$Res>
    implements _$CommunityReviewsFlowStateCopyWith<$Res> {
  __$CommunityReviewsFlowStateCopyWithImpl(this._self, this._then);

  final _CommunityReviewsFlowState _self;
  final $Res Function(_CommunityReviewsFlowState) _then;

/// Create a copy of CommunityReviewsFlowState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? preview = freezed,}) {
  return _then(_CommunityReviewsFlowState(
preview: freezed == preview ? _self.preview : preview // ignore: cast_nullable_to_non_nullable
as Review?,
  ));
}

/// Create a copy of CommunityReviewsFlowState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReviewCopyWith<$Res>? get preview {
    if (_self.preview == null) {
    return null;
  }

  return $ReviewCopyWith<$Res>(_self.preview!, (value) {
    return _then(_self.copyWith(preview: value));
  });
}
}

// dart format on
