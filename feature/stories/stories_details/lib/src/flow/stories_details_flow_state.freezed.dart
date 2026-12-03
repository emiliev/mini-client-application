// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stories_details_flow_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$StoriesDetailsFlowState {

/// The story the flow opened on; the flow starts from the id alone (plan 01 §4.4).
 StoryId get storyId;
/// Create a copy of StoriesDetailsFlowState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StoriesDetailsFlowStateCopyWith<StoriesDetailsFlowState> get copyWith => _$StoriesDetailsFlowStateCopyWithImpl<StoriesDetailsFlowState>(this as StoriesDetailsFlowState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as StoriesDetailsFlowState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StoriesDetailsFlowState&&(identical(other.storyId, _this.storyId) || other.storyId == _this.storyId));
}


@override
int get hashCode {
  final _this = this as StoriesDetailsFlowState;
  return Object.hash(runtimeType,_this.storyId);
}

@override
String toString() {
  final _this = this as StoriesDetailsFlowState;
  return 'StoriesDetailsFlowState(storyId: ${_this.storyId})';
}


}

/// @nodoc
abstract mixin class $StoriesDetailsFlowStateCopyWith<$Res>  {
  factory $StoriesDetailsFlowStateCopyWith(StoriesDetailsFlowState value, $Res Function(StoriesDetailsFlowState) _then) = _$StoriesDetailsFlowStateCopyWithImpl;
@useResult
$Res call({
 StoryId storyId
});




}
/// @nodoc
class _$StoriesDetailsFlowStateCopyWithImpl<$Res>
    implements $StoriesDetailsFlowStateCopyWith<$Res> {
  _$StoriesDetailsFlowStateCopyWithImpl(this._self, this._then);

  final StoriesDetailsFlowState _self;
  final $Res Function(StoriesDetailsFlowState) _then;

/// Create a copy of StoriesDetailsFlowState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? storyId = null,}) {
  return _then(StoriesDetailsFlowState(
storyId: null == storyId ? _self.storyId : storyId // ignore: cast_nullable_to_non_nullable
as StoryId,
  ));
}

}


/// Adds pattern-matching-related methods to [StoriesDetailsFlowState].
extension StoriesDetailsFlowStatePatterns on StoriesDetailsFlowState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StoriesDetailsFlowState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StoriesDetailsFlowState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StoriesDetailsFlowState value)  $default,){
final _that = this;
switch (_that) {
case _StoriesDetailsFlowState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StoriesDetailsFlowState value)?  $default,){
final _that = this;
switch (_that) {
case _StoriesDetailsFlowState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( StoryId storyId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StoriesDetailsFlowState() when $default != null:
return $default(_that.storyId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( StoryId storyId)  $default,) {final _that = this;
switch (_that) {
case _StoriesDetailsFlowState():
return $default(_that.storyId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( StoryId storyId)?  $default,) {final _that = this;
switch (_that) {
case _StoriesDetailsFlowState() when $default != null:
return $default(_that.storyId);case _:
  return null;

}
}

}

/// @nodoc


class _StoriesDetailsFlowState implements StoriesDetailsFlowState {
  const _StoriesDetailsFlowState({required this.storyId});
  

/// The story the flow opened on; the flow starts from the id alone (plan 01 §4.4).
@override final  StoryId storyId;

/// Create a copy of StoriesDetailsFlowState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StoriesDetailsFlowStateCopyWith<_StoriesDetailsFlowState> get copyWith => __$StoriesDetailsFlowStateCopyWithImpl<_StoriesDetailsFlowState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StoriesDetailsFlowState&&(identical(other.storyId, storyId) || other.storyId == storyId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,storyId);
}

@override
String toString() {
    return 'StoriesDetailsFlowState(storyId: $storyId)';
}


}

/// @nodoc
abstract mixin class _$StoriesDetailsFlowStateCopyWith<$Res> implements $StoriesDetailsFlowStateCopyWith<$Res> {
  factory _$StoriesDetailsFlowStateCopyWith(_StoriesDetailsFlowState value, $Res Function(_StoriesDetailsFlowState) _then) = __$StoriesDetailsFlowStateCopyWithImpl;
@override @useResult
$Res call({
 StoryId storyId
});




}
/// @nodoc
class __$StoriesDetailsFlowStateCopyWithImpl<$Res>
    implements _$StoriesDetailsFlowStateCopyWith<$Res> {
  __$StoriesDetailsFlowStateCopyWithImpl(this._self, this._then);

  final _StoriesDetailsFlowState _self;
  final $Res Function(_StoriesDetailsFlowState) _then;

/// Create a copy of StoriesDetailsFlowState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? storyId = null,}) {
  return _then(_StoriesDetailsFlowState(
storyId: null == storyId ? _self.storyId : storyId // ignore: cast_nullable_to_non_nullable
as StoryId,
  ));
}


}

// dart format on
