// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'library_history_flow_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LibraryHistoryFlowState {

/// The visit whose preview is open: the summary the list loaded, so
/// the preview needs no second request and the repository stays stateless.
 Visit? get preview;
/// Create a copy of LibraryHistoryFlowState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LibraryHistoryFlowStateCopyWith<LibraryHistoryFlowState> get copyWith => _$LibraryHistoryFlowStateCopyWithImpl<LibraryHistoryFlowState>(this as LibraryHistoryFlowState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as LibraryHistoryFlowState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LibraryHistoryFlowState&&(identical(other.preview, _this.preview) || other.preview == _this.preview));
}


@override
int get hashCode {
  final _this = this as LibraryHistoryFlowState;
  return Object.hash(runtimeType,_this.preview);
}

@override
String toString() {
  final _this = this as LibraryHistoryFlowState;
  return 'LibraryHistoryFlowState(preview: ${_this.preview})';
}


}

/// @nodoc
abstract mixin class $LibraryHistoryFlowStateCopyWith<$Res>  {
  factory $LibraryHistoryFlowStateCopyWith(LibraryHistoryFlowState value, $Res Function(LibraryHistoryFlowState) _then) = _$LibraryHistoryFlowStateCopyWithImpl;
@useResult
$Res call({
 Visit? preview
});


$VisitCopyWith<$Res>? get preview;

}
/// @nodoc
class _$LibraryHistoryFlowStateCopyWithImpl<$Res>
    implements $LibraryHistoryFlowStateCopyWith<$Res> {
  _$LibraryHistoryFlowStateCopyWithImpl(this._self, this._then);

  final LibraryHistoryFlowState _self;
  final $Res Function(LibraryHistoryFlowState) _then;

/// Create a copy of LibraryHistoryFlowState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? preview = freezed,}) {
  return _then(LibraryHistoryFlowState(
preview: freezed == preview ? _self.preview : preview // ignore: cast_nullable_to_non_nullable
as Visit?,
  ));
}
/// Create a copy of LibraryHistoryFlowState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VisitCopyWith<$Res>? get preview {
    if (_self.preview == null) {
    return null;
  }

  return $VisitCopyWith<$Res>(_self.preview!, (value) {
    return _then(_self.copyWith(preview: value));
  });
}
}


/// Adds pattern-matching-related methods to [LibraryHistoryFlowState].
extension LibraryHistoryFlowStatePatterns on LibraryHistoryFlowState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LibraryHistoryFlowState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LibraryHistoryFlowState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LibraryHistoryFlowState value)  $default,){
final _that = this;
switch (_that) {
case _LibraryHistoryFlowState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LibraryHistoryFlowState value)?  $default,){
final _that = this;
switch (_that) {
case _LibraryHistoryFlowState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Visit? preview)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LibraryHistoryFlowState() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Visit? preview)  $default,) {final _that = this;
switch (_that) {
case _LibraryHistoryFlowState():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Visit? preview)?  $default,) {final _that = this;
switch (_that) {
case _LibraryHistoryFlowState() when $default != null:
return $default(_that.preview);case _:
  return null;

}
}

}

/// @nodoc


class _LibraryHistoryFlowState implements LibraryHistoryFlowState {
  const _LibraryHistoryFlowState({this.preview});
  

/// The visit whose preview is open: the summary the list loaded, so
/// the preview needs no second request and the repository stays stateless.
@override final  Visit? preview;

/// Create a copy of LibraryHistoryFlowState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LibraryHistoryFlowStateCopyWith<_LibraryHistoryFlowState> get copyWith => __$LibraryHistoryFlowStateCopyWithImpl<_LibraryHistoryFlowState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LibraryHistoryFlowState&&(identical(other.preview, preview) || other.preview == preview));
}


@override
int get hashCode {
    return Object.hash(runtimeType,preview);
}

@override
String toString() {
    return 'LibraryHistoryFlowState(preview: $preview)';
}


}

/// @nodoc
abstract mixin class _$LibraryHistoryFlowStateCopyWith<$Res> implements $LibraryHistoryFlowStateCopyWith<$Res> {
  factory _$LibraryHistoryFlowStateCopyWith(_LibraryHistoryFlowState value, $Res Function(_LibraryHistoryFlowState) _then) = __$LibraryHistoryFlowStateCopyWithImpl;
@override @useResult
$Res call({
 Visit? preview
});


@override $VisitCopyWith<$Res>? get preview;

}
/// @nodoc
class __$LibraryHistoryFlowStateCopyWithImpl<$Res>
    implements _$LibraryHistoryFlowStateCopyWith<$Res> {
  __$LibraryHistoryFlowStateCopyWithImpl(this._self, this._then);

  final _LibraryHistoryFlowState _self;
  final $Res Function(_LibraryHistoryFlowState) _then;

/// Create a copy of LibraryHistoryFlowState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? preview = freezed,}) {
  return _then(_LibraryHistoryFlowState(
preview: freezed == preview ? _self.preview : preview // ignore: cast_nullable_to_non_nullable
as Visit?,
  ));
}

/// Create a copy of LibraryHistoryFlowState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VisitCopyWith<$Res>? get preview {
    if (_self.preview == null) {
    return null;
  }

  return $VisitCopyWith<$Res>(_self.preview!, (value) {
    return _then(_self.copyWith(preview: value));
  });
}
}

// dart format on
