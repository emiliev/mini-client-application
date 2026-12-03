// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'comics_list_flow_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ComicsListFlowState {

/// The issue whose preview is open: the summary the list loaded, so
/// the preview needs no second request and the repository stays stateless.
 Issue? get preview;
/// Create a copy of ComicsListFlowState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ComicsListFlowStateCopyWith<ComicsListFlowState> get copyWith => _$ComicsListFlowStateCopyWithImpl<ComicsListFlowState>(this as ComicsListFlowState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ComicsListFlowState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ComicsListFlowState&&(identical(other.preview, _this.preview) || other.preview == _this.preview));
}


@override
int get hashCode {
  final _this = this as ComicsListFlowState;
  return Object.hash(runtimeType,_this.preview);
}

@override
String toString() {
  final _this = this as ComicsListFlowState;
  return 'ComicsListFlowState(preview: ${_this.preview})';
}


}

/// @nodoc
abstract mixin class $ComicsListFlowStateCopyWith<$Res>  {
  factory $ComicsListFlowStateCopyWith(ComicsListFlowState value, $Res Function(ComicsListFlowState) _then) = _$ComicsListFlowStateCopyWithImpl;
@useResult
$Res call({
 Issue? preview
});


$IssueCopyWith<$Res>? get preview;

}
/// @nodoc
class _$ComicsListFlowStateCopyWithImpl<$Res>
    implements $ComicsListFlowStateCopyWith<$Res> {
  _$ComicsListFlowStateCopyWithImpl(this._self, this._then);

  final ComicsListFlowState _self;
  final $Res Function(ComicsListFlowState) _then;

/// Create a copy of ComicsListFlowState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? preview = freezed,}) {
  return _then(ComicsListFlowState(
preview: freezed == preview ? _self.preview : preview // ignore: cast_nullable_to_non_nullable
as Issue?,
  ));
}
/// Create a copy of ComicsListFlowState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$IssueCopyWith<$Res>? get preview {
    if (_self.preview == null) {
    return null;
  }

  return $IssueCopyWith<$Res>(_self.preview!, (value) {
    return _then(_self.copyWith(preview: value));
  });
}
}


/// Adds pattern-matching-related methods to [ComicsListFlowState].
extension ComicsListFlowStatePatterns on ComicsListFlowState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ComicsListFlowState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ComicsListFlowState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ComicsListFlowState value)  $default,){
final _that = this;
switch (_that) {
case _ComicsListFlowState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ComicsListFlowState value)?  $default,){
final _that = this;
switch (_that) {
case _ComicsListFlowState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Issue? preview)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ComicsListFlowState() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Issue? preview)  $default,) {final _that = this;
switch (_that) {
case _ComicsListFlowState():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Issue? preview)?  $default,) {final _that = this;
switch (_that) {
case _ComicsListFlowState() when $default != null:
return $default(_that.preview);case _:
  return null;

}
}

}

/// @nodoc


class _ComicsListFlowState implements ComicsListFlowState {
  const _ComicsListFlowState({this.preview});
  

/// The issue whose preview is open: the summary the list loaded, so
/// the preview needs no second request and the repository stays stateless.
@override final  Issue? preview;

/// Create a copy of ComicsListFlowState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ComicsListFlowStateCopyWith<_ComicsListFlowState> get copyWith => __$ComicsListFlowStateCopyWithImpl<_ComicsListFlowState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ComicsListFlowState&&(identical(other.preview, preview) || other.preview == preview));
}


@override
int get hashCode {
    return Object.hash(runtimeType,preview);
}

@override
String toString() {
    return 'ComicsListFlowState(preview: $preview)';
}


}

/// @nodoc
abstract mixin class _$ComicsListFlowStateCopyWith<$Res> implements $ComicsListFlowStateCopyWith<$Res> {
  factory _$ComicsListFlowStateCopyWith(_ComicsListFlowState value, $Res Function(_ComicsListFlowState) _then) = __$ComicsListFlowStateCopyWithImpl;
@override @useResult
$Res call({
 Issue? preview
});


@override $IssueCopyWith<$Res>? get preview;

}
/// @nodoc
class __$ComicsListFlowStateCopyWithImpl<$Res>
    implements _$ComicsListFlowStateCopyWith<$Res> {
  __$ComicsListFlowStateCopyWithImpl(this._self, this._then);

  final _ComicsListFlowState _self;
  final $Res Function(_ComicsListFlowState) _then;

/// Create a copy of ComicsListFlowState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? preview = freezed,}) {
  return _then(_ComicsListFlowState(
preview: freezed == preview ? _self.preview : preview // ignore: cast_nullable_to_non_nullable
as Issue?,
  ));
}

/// Create a copy of ComicsListFlowState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$IssueCopyWith<$Res>? get preview {
    if (_self.preview == null) {
    return null;
  }

  return $IssueCopyWith<$Res>(_self.preview!, (value) {
    return _then(_self.copyWith(preview: value));
  });
}
}

// dart format on
