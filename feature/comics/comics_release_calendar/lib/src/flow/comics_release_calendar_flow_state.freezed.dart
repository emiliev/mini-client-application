// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'comics_release_calendar_flow_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ComicsReleaseCalendarFlowState {

/// The release whose preview is open: the summary the list loaded, so
/// the preview needs no second request and the repository stays stateless.
 Release? get preview;
/// Create a copy of ComicsReleaseCalendarFlowState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ComicsReleaseCalendarFlowStateCopyWith<ComicsReleaseCalendarFlowState> get copyWith => _$ComicsReleaseCalendarFlowStateCopyWithImpl<ComicsReleaseCalendarFlowState>(this as ComicsReleaseCalendarFlowState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ComicsReleaseCalendarFlowState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ComicsReleaseCalendarFlowState&&(identical(other.preview, _this.preview) || other.preview == _this.preview));
}


@override
int get hashCode {
  final _this = this as ComicsReleaseCalendarFlowState;
  return Object.hash(runtimeType,_this.preview);
}

@override
String toString() {
  final _this = this as ComicsReleaseCalendarFlowState;
  return 'ComicsReleaseCalendarFlowState(preview: ${_this.preview})';
}


}

/// @nodoc
abstract mixin class $ComicsReleaseCalendarFlowStateCopyWith<$Res>  {
  factory $ComicsReleaseCalendarFlowStateCopyWith(ComicsReleaseCalendarFlowState value, $Res Function(ComicsReleaseCalendarFlowState) _then) = _$ComicsReleaseCalendarFlowStateCopyWithImpl;
@useResult
$Res call({
 Release? preview
});


$ReleaseCopyWith<$Res>? get preview;

}
/// @nodoc
class _$ComicsReleaseCalendarFlowStateCopyWithImpl<$Res>
    implements $ComicsReleaseCalendarFlowStateCopyWith<$Res> {
  _$ComicsReleaseCalendarFlowStateCopyWithImpl(this._self, this._then);

  final ComicsReleaseCalendarFlowState _self;
  final $Res Function(ComicsReleaseCalendarFlowState) _then;

/// Create a copy of ComicsReleaseCalendarFlowState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? preview = freezed,}) {
  return _then(ComicsReleaseCalendarFlowState(
preview: freezed == preview ? _self.preview : preview // ignore: cast_nullable_to_non_nullable
as Release?,
  ));
}
/// Create a copy of ComicsReleaseCalendarFlowState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReleaseCopyWith<$Res>? get preview {
    if (_self.preview == null) {
    return null;
  }

  return $ReleaseCopyWith<$Res>(_self.preview!, (value) {
    return _then(_self.copyWith(preview: value));
  });
}
}


/// Adds pattern-matching-related methods to [ComicsReleaseCalendarFlowState].
extension ComicsReleaseCalendarFlowStatePatterns on ComicsReleaseCalendarFlowState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ComicsReleaseCalendarFlowState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ComicsReleaseCalendarFlowState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ComicsReleaseCalendarFlowState value)  $default,){
final _that = this;
switch (_that) {
case _ComicsReleaseCalendarFlowState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ComicsReleaseCalendarFlowState value)?  $default,){
final _that = this;
switch (_that) {
case _ComicsReleaseCalendarFlowState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Release? preview)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ComicsReleaseCalendarFlowState() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Release? preview)  $default,) {final _that = this;
switch (_that) {
case _ComicsReleaseCalendarFlowState():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Release? preview)?  $default,) {final _that = this;
switch (_that) {
case _ComicsReleaseCalendarFlowState() when $default != null:
return $default(_that.preview);case _:
  return null;

}
}

}

/// @nodoc


class _ComicsReleaseCalendarFlowState implements ComicsReleaseCalendarFlowState {
  const _ComicsReleaseCalendarFlowState({this.preview});
  

/// The release whose preview is open: the summary the list loaded, so
/// the preview needs no second request and the repository stays stateless.
@override final  Release? preview;

/// Create a copy of ComicsReleaseCalendarFlowState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ComicsReleaseCalendarFlowStateCopyWith<_ComicsReleaseCalendarFlowState> get copyWith => __$ComicsReleaseCalendarFlowStateCopyWithImpl<_ComicsReleaseCalendarFlowState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ComicsReleaseCalendarFlowState&&(identical(other.preview, preview) || other.preview == preview));
}


@override
int get hashCode {
    return Object.hash(runtimeType,preview);
}

@override
String toString() {
    return 'ComicsReleaseCalendarFlowState(preview: $preview)';
}


}

/// @nodoc
abstract mixin class _$ComicsReleaseCalendarFlowStateCopyWith<$Res> implements $ComicsReleaseCalendarFlowStateCopyWith<$Res> {
  factory _$ComicsReleaseCalendarFlowStateCopyWith(_ComicsReleaseCalendarFlowState value, $Res Function(_ComicsReleaseCalendarFlowState) _then) = __$ComicsReleaseCalendarFlowStateCopyWithImpl;
@override @useResult
$Res call({
 Release? preview
});


@override $ReleaseCopyWith<$Res>? get preview;

}
/// @nodoc
class __$ComicsReleaseCalendarFlowStateCopyWithImpl<$Res>
    implements _$ComicsReleaseCalendarFlowStateCopyWith<$Res> {
  __$ComicsReleaseCalendarFlowStateCopyWithImpl(this._self, this._then);

  final _ComicsReleaseCalendarFlowState _self;
  final $Res Function(_ComicsReleaseCalendarFlowState) _then;

/// Create a copy of ComicsReleaseCalendarFlowState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? preview = freezed,}) {
  return _then(_ComicsReleaseCalendarFlowState(
preview: freezed == preview ? _self.preview : preview // ignore: cast_nullable_to_non_nullable
as Release?,
  ));
}

/// Create a copy of ComicsReleaseCalendarFlowState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReleaseCopyWith<$Res>? get preview {
    if (_self.preview == null) {
    return null;
  }

  return $ReleaseCopyWith<$Res>(_self.preview!, (value) {
    return _then(_self.copyWith(preview: value));
  });
}
}

// dart format on
