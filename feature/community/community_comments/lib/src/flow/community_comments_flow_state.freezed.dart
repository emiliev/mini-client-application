// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'community_comments_flow_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CommunityCommentsFlowState {

/// The comment whose preview is open: the summary the list loaded, so
/// the preview needs no second request and the repository stays stateless.
 Comment? get preview;
/// Create a copy of CommunityCommentsFlowState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CommunityCommentsFlowStateCopyWith<CommunityCommentsFlowState> get copyWith => _$CommunityCommentsFlowStateCopyWithImpl<CommunityCommentsFlowState>(this as CommunityCommentsFlowState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CommunityCommentsFlowState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CommunityCommentsFlowState&&(identical(other.preview, _this.preview) || other.preview == _this.preview));
}


@override
int get hashCode {
  final _this = this as CommunityCommentsFlowState;
  return Object.hash(runtimeType,_this.preview);
}

@override
String toString() {
  final _this = this as CommunityCommentsFlowState;
  return 'CommunityCommentsFlowState(preview: ${_this.preview})';
}


}

/// @nodoc
abstract mixin class $CommunityCommentsFlowStateCopyWith<$Res>  {
  factory $CommunityCommentsFlowStateCopyWith(CommunityCommentsFlowState value, $Res Function(CommunityCommentsFlowState) _then) = _$CommunityCommentsFlowStateCopyWithImpl;
@useResult
$Res call({
 Comment? preview
});


$CommentCopyWith<$Res>? get preview;

}
/// @nodoc
class _$CommunityCommentsFlowStateCopyWithImpl<$Res>
    implements $CommunityCommentsFlowStateCopyWith<$Res> {
  _$CommunityCommentsFlowStateCopyWithImpl(this._self, this._then);

  final CommunityCommentsFlowState _self;
  final $Res Function(CommunityCommentsFlowState) _then;

/// Create a copy of CommunityCommentsFlowState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? preview = freezed,}) {
  return _then(CommunityCommentsFlowState(
preview: freezed == preview ? _self.preview : preview // ignore: cast_nullable_to_non_nullable
as Comment?,
  ));
}
/// Create a copy of CommunityCommentsFlowState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CommentCopyWith<$Res>? get preview {
    if (_self.preview == null) {
    return null;
  }

  return $CommentCopyWith<$Res>(_self.preview!, (value) {
    return _then(_self.copyWith(preview: value));
  });
}
}


/// Adds pattern-matching-related methods to [CommunityCommentsFlowState].
extension CommunityCommentsFlowStatePatterns on CommunityCommentsFlowState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CommunityCommentsFlowState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CommunityCommentsFlowState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CommunityCommentsFlowState value)  $default,){
final _that = this;
switch (_that) {
case _CommunityCommentsFlowState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CommunityCommentsFlowState value)?  $default,){
final _that = this;
switch (_that) {
case _CommunityCommentsFlowState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Comment? preview)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CommunityCommentsFlowState() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Comment? preview)  $default,) {final _that = this;
switch (_that) {
case _CommunityCommentsFlowState():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Comment? preview)?  $default,) {final _that = this;
switch (_that) {
case _CommunityCommentsFlowState() when $default != null:
return $default(_that.preview);case _:
  return null;

}
}

}

/// @nodoc


class _CommunityCommentsFlowState implements CommunityCommentsFlowState {
  const _CommunityCommentsFlowState({this.preview});
  

/// The comment whose preview is open: the summary the list loaded, so
/// the preview needs no second request and the repository stays stateless.
@override final  Comment? preview;

/// Create a copy of CommunityCommentsFlowState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CommunityCommentsFlowStateCopyWith<_CommunityCommentsFlowState> get copyWith => __$CommunityCommentsFlowStateCopyWithImpl<_CommunityCommentsFlowState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CommunityCommentsFlowState&&(identical(other.preview, preview) || other.preview == preview));
}


@override
int get hashCode {
    return Object.hash(runtimeType,preview);
}

@override
String toString() {
    return 'CommunityCommentsFlowState(preview: $preview)';
}


}

/// @nodoc
abstract mixin class _$CommunityCommentsFlowStateCopyWith<$Res> implements $CommunityCommentsFlowStateCopyWith<$Res> {
  factory _$CommunityCommentsFlowStateCopyWith(_CommunityCommentsFlowState value, $Res Function(_CommunityCommentsFlowState) _then) = __$CommunityCommentsFlowStateCopyWithImpl;
@override @useResult
$Res call({
 Comment? preview
});


@override $CommentCopyWith<$Res>? get preview;

}
/// @nodoc
class __$CommunityCommentsFlowStateCopyWithImpl<$Res>
    implements _$CommunityCommentsFlowStateCopyWith<$Res> {
  __$CommunityCommentsFlowStateCopyWithImpl(this._self, this._then);

  final _CommunityCommentsFlowState _self;
  final $Res Function(_CommunityCommentsFlowState) _then;

/// Create a copy of CommunityCommentsFlowState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? preview = freezed,}) {
  return _then(_CommunityCommentsFlowState(
preview: freezed == preview ? _self.preview : preview // ignore: cast_nullable_to_non_nullable
as Comment?,
  ));
}

/// Create a copy of CommunityCommentsFlowState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CommentCopyWith<$Res>? get preview {
    if (_self.preview == null) {
    return null;
  }

  return $CommentCopyWith<$Res>(_self.preview!, (value) {
    return _then(_self.copyWith(preview: value));
  });
}
}

// dart format on
