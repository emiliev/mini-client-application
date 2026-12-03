// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'library_collections_flow_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LibraryCollectionsFlowState {

/// The volume whose preview is open: the summary the list loaded, so
/// the preview needs no second request and the repository stays stateless.
 Volume? get preview;
/// Create a copy of LibraryCollectionsFlowState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LibraryCollectionsFlowStateCopyWith<LibraryCollectionsFlowState> get copyWith => _$LibraryCollectionsFlowStateCopyWithImpl<LibraryCollectionsFlowState>(this as LibraryCollectionsFlowState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as LibraryCollectionsFlowState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LibraryCollectionsFlowState&&(identical(other.preview, _this.preview) || other.preview == _this.preview));
}


@override
int get hashCode {
  final _this = this as LibraryCollectionsFlowState;
  return Object.hash(runtimeType,_this.preview);
}

@override
String toString() {
  final _this = this as LibraryCollectionsFlowState;
  return 'LibraryCollectionsFlowState(preview: ${_this.preview})';
}


}

/// @nodoc
abstract mixin class $LibraryCollectionsFlowStateCopyWith<$Res>  {
  factory $LibraryCollectionsFlowStateCopyWith(LibraryCollectionsFlowState value, $Res Function(LibraryCollectionsFlowState) _then) = _$LibraryCollectionsFlowStateCopyWithImpl;
@useResult
$Res call({
 Volume? preview
});


$VolumeCopyWith<$Res>? get preview;

}
/// @nodoc
class _$LibraryCollectionsFlowStateCopyWithImpl<$Res>
    implements $LibraryCollectionsFlowStateCopyWith<$Res> {
  _$LibraryCollectionsFlowStateCopyWithImpl(this._self, this._then);

  final LibraryCollectionsFlowState _self;
  final $Res Function(LibraryCollectionsFlowState) _then;

/// Create a copy of LibraryCollectionsFlowState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? preview = freezed,}) {
  return _then(LibraryCollectionsFlowState(
preview: freezed == preview ? _self.preview : preview // ignore: cast_nullable_to_non_nullable
as Volume?,
  ));
}
/// Create a copy of LibraryCollectionsFlowState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VolumeCopyWith<$Res>? get preview {
    if (_self.preview == null) {
    return null;
  }

  return $VolumeCopyWith<$Res>(_self.preview!, (value) {
    return _then(_self.copyWith(preview: value));
  });
}
}


/// Adds pattern-matching-related methods to [LibraryCollectionsFlowState].
extension LibraryCollectionsFlowStatePatterns on LibraryCollectionsFlowState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LibraryCollectionsFlowState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LibraryCollectionsFlowState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LibraryCollectionsFlowState value)  $default,){
final _that = this;
switch (_that) {
case _LibraryCollectionsFlowState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LibraryCollectionsFlowState value)?  $default,){
final _that = this;
switch (_that) {
case _LibraryCollectionsFlowState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Volume? preview)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LibraryCollectionsFlowState() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Volume? preview)  $default,) {final _that = this;
switch (_that) {
case _LibraryCollectionsFlowState():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Volume? preview)?  $default,) {final _that = this;
switch (_that) {
case _LibraryCollectionsFlowState() when $default != null:
return $default(_that.preview);case _:
  return null;

}
}

}

/// @nodoc


class _LibraryCollectionsFlowState implements LibraryCollectionsFlowState {
  const _LibraryCollectionsFlowState({this.preview});
  

/// The volume whose preview is open: the summary the list loaded, so
/// the preview needs no second request and the repository stays stateless.
@override final  Volume? preview;

/// Create a copy of LibraryCollectionsFlowState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LibraryCollectionsFlowStateCopyWith<_LibraryCollectionsFlowState> get copyWith => __$LibraryCollectionsFlowStateCopyWithImpl<_LibraryCollectionsFlowState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LibraryCollectionsFlowState&&(identical(other.preview, preview) || other.preview == preview));
}


@override
int get hashCode {
    return Object.hash(runtimeType,preview);
}

@override
String toString() {
    return 'LibraryCollectionsFlowState(preview: $preview)';
}


}

/// @nodoc
abstract mixin class _$LibraryCollectionsFlowStateCopyWith<$Res> implements $LibraryCollectionsFlowStateCopyWith<$Res> {
  factory _$LibraryCollectionsFlowStateCopyWith(_LibraryCollectionsFlowState value, $Res Function(_LibraryCollectionsFlowState) _then) = __$LibraryCollectionsFlowStateCopyWithImpl;
@override @useResult
$Res call({
 Volume? preview
});


@override $VolumeCopyWith<$Res>? get preview;

}
/// @nodoc
class __$LibraryCollectionsFlowStateCopyWithImpl<$Res>
    implements _$LibraryCollectionsFlowStateCopyWith<$Res> {
  __$LibraryCollectionsFlowStateCopyWithImpl(this._self, this._then);

  final _LibraryCollectionsFlowState _self;
  final $Res Function(_LibraryCollectionsFlowState) _then;

/// Create a copy of LibraryCollectionsFlowState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? preview = freezed,}) {
  return _then(_LibraryCollectionsFlowState(
preview: freezed == preview ? _self.preview : preview // ignore: cast_nullable_to_non_nullable
as Volume?,
  ));
}

/// Create a copy of LibraryCollectionsFlowState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VolumeCopyWith<$Res>? get preview {
    if (_self.preview == null) {
    return null;
  }

  return $VolumeCopyWith<$Res>(_self.preview!, (value) {
    return _then(_self.copyWith(preview: value));
  });
}
}

// dart format on
