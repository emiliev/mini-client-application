// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stories_list_flow_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$StoriesListFlowState {

/// The story whose preview is open: the summary the list loaded, so
/// the preview needs no second request and the repository stays stateless.
 Story? get preview;
/// Create a copy of StoriesListFlowState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StoriesListFlowStateCopyWith<StoriesListFlowState> get copyWith => _$StoriesListFlowStateCopyWithImpl<StoriesListFlowState>(this as StoriesListFlowState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as StoriesListFlowState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StoriesListFlowState&&(identical(other.preview, _this.preview) || other.preview == _this.preview));
}


@override
int get hashCode {
  final _this = this as StoriesListFlowState;
  return Object.hash(runtimeType,_this.preview);
}

@override
String toString() {
  final _this = this as StoriesListFlowState;
  return 'StoriesListFlowState(preview: ${_this.preview})';
}


}

/// @nodoc
abstract mixin class $StoriesListFlowStateCopyWith<$Res>  {
  factory $StoriesListFlowStateCopyWith(StoriesListFlowState value, $Res Function(StoriesListFlowState) _then) = _$StoriesListFlowStateCopyWithImpl;
@useResult
$Res call({
 Story? preview
});


$StoryCopyWith<$Res>? get preview;

}
/// @nodoc
class _$StoriesListFlowStateCopyWithImpl<$Res>
    implements $StoriesListFlowStateCopyWith<$Res> {
  _$StoriesListFlowStateCopyWithImpl(this._self, this._then);

  final StoriesListFlowState _self;
  final $Res Function(StoriesListFlowState) _then;

/// Create a copy of StoriesListFlowState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? preview = freezed,}) {
  return _then(StoriesListFlowState(
preview: freezed == preview ? _self.preview : preview // ignore: cast_nullable_to_non_nullable
as Story?,
  ));
}
/// Create a copy of StoriesListFlowState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StoryCopyWith<$Res>? get preview {
    if (_self.preview == null) {
    return null;
  }

  return $StoryCopyWith<$Res>(_self.preview!, (value) {
    return _then(_self.copyWith(preview: value));
  });
}
}


/// Adds pattern-matching-related methods to [StoriesListFlowState].
extension StoriesListFlowStatePatterns on StoriesListFlowState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StoriesListFlowState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StoriesListFlowState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StoriesListFlowState value)  $default,){
final _that = this;
switch (_that) {
case _StoriesListFlowState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StoriesListFlowState value)?  $default,){
final _that = this;
switch (_that) {
case _StoriesListFlowState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Story? preview)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StoriesListFlowState() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Story? preview)  $default,) {final _that = this;
switch (_that) {
case _StoriesListFlowState():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Story? preview)?  $default,) {final _that = this;
switch (_that) {
case _StoriesListFlowState() when $default != null:
return $default(_that.preview);case _:
  return null;

}
}

}

/// @nodoc


class _StoriesListFlowState implements StoriesListFlowState {
  const _StoriesListFlowState({this.preview});
  

/// The story whose preview is open: the summary the list loaded, so
/// the preview needs no second request and the repository stays stateless.
@override final  Story? preview;

/// Create a copy of StoriesListFlowState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StoriesListFlowStateCopyWith<_StoriesListFlowState> get copyWith => __$StoriesListFlowStateCopyWithImpl<_StoriesListFlowState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StoriesListFlowState&&(identical(other.preview, preview) || other.preview == preview));
}


@override
int get hashCode {
    return Object.hash(runtimeType,preview);
}

@override
String toString() {
    return 'StoriesListFlowState(preview: $preview)';
}


}

/// @nodoc
abstract mixin class _$StoriesListFlowStateCopyWith<$Res> implements $StoriesListFlowStateCopyWith<$Res> {
  factory _$StoriesListFlowStateCopyWith(_StoriesListFlowState value, $Res Function(_StoriesListFlowState) _then) = __$StoriesListFlowStateCopyWithImpl;
@override @useResult
$Res call({
 Story? preview
});


@override $StoryCopyWith<$Res>? get preview;

}
/// @nodoc
class __$StoriesListFlowStateCopyWithImpl<$Res>
    implements _$StoriesListFlowStateCopyWith<$Res> {
  __$StoriesListFlowStateCopyWithImpl(this._self, this._then);

  final _StoriesListFlowState _self;
  final $Res Function(_StoriesListFlowState) _then;

/// Create a copy of StoriesListFlowState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? preview = freezed,}) {
  return _then(_StoriesListFlowState(
preview: freezed == preview ? _self.preview : preview // ignore: cast_nullable_to_non_nullable
as Story?,
  ));
}

/// Create a copy of StoriesListFlowState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StoryCopyWith<$Res>? get preview {
    if (_self.preview == null) {
    return null;
  }

  return $StoryCopyWith<$Res>(_self.preview!, (value) {
    return _then(_self.copyWith(preview: value));
  });
}
}

// dart format on
