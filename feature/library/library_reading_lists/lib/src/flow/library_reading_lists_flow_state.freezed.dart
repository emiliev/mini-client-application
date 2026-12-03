// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'library_reading_lists_flow_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LibraryReadingListsFlowState {

/// The shelf whose preview is open: the summary the list loaded, so
/// the preview needs no second request and the repository stays stateless.
 Shelf? get preview;
/// Create a copy of LibraryReadingListsFlowState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LibraryReadingListsFlowStateCopyWith<LibraryReadingListsFlowState> get copyWith => _$LibraryReadingListsFlowStateCopyWithImpl<LibraryReadingListsFlowState>(this as LibraryReadingListsFlowState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as LibraryReadingListsFlowState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LibraryReadingListsFlowState&&(identical(other.preview, _this.preview) || other.preview == _this.preview));
}


@override
int get hashCode {
  final _this = this as LibraryReadingListsFlowState;
  return Object.hash(runtimeType,_this.preview);
}

@override
String toString() {
  final _this = this as LibraryReadingListsFlowState;
  return 'LibraryReadingListsFlowState(preview: ${_this.preview})';
}


}

/// @nodoc
abstract mixin class $LibraryReadingListsFlowStateCopyWith<$Res>  {
  factory $LibraryReadingListsFlowStateCopyWith(LibraryReadingListsFlowState value, $Res Function(LibraryReadingListsFlowState) _then) = _$LibraryReadingListsFlowStateCopyWithImpl;
@useResult
$Res call({
 Shelf? preview
});


$ShelfCopyWith<$Res>? get preview;

}
/// @nodoc
class _$LibraryReadingListsFlowStateCopyWithImpl<$Res>
    implements $LibraryReadingListsFlowStateCopyWith<$Res> {
  _$LibraryReadingListsFlowStateCopyWithImpl(this._self, this._then);

  final LibraryReadingListsFlowState _self;
  final $Res Function(LibraryReadingListsFlowState) _then;

/// Create a copy of LibraryReadingListsFlowState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? preview = freezed,}) {
  return _then(LibraryReadingListsFlowState(
preview: freezed == preview ? _self.preview : preview // ignore: cast_nullable_to_non_nullable
as Shelf?,
  ));
}
/// Create a copy of LibraryReadingListsFlowState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ShelfCopyWith<$Res>? get preview {
    if (_self.preview == null) {
    return null;
  }

  return $ShelfCopyWith<$Res>(_self.preview!, (value) {
    return _then(_self.copyWith(preview: value));
  });
}
}


/// Adds pattern-matching-related methods to [LibraryReadingListsFlowState].
extension LibraryReadingListsFlowStatePatterns on LibraryReadingListsFlowState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LibraryReadingListsFlowState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LibraryReadingListsFlowState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LibraryReadingListsFlowState value)  $default,){
final _that = this;
switch (_that) {
case _LibraryReadingListsFlowState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LibraryReadingListsFlowState value)?  $default,){
final _that = this;
switch (_that) {
case _LibraryReadingListsFlowState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Shelf? preview)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LibraryReadingListsFlowState() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Shelf? preview)  $default,) {final _that = this;
switch (_that) {
case _LibraryReadingListsFlowState():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Shelf? preview)?  $default,) {final _that = this;
switch (_that) {
case _LibraryReadingListsFlowState() when $default != null:
return $default(_that.preview);case _:
  return null;

}
}

}

/// @nodoc


class _LibraryReadingListsFlowState implements LibraryReadingListsFlowState {
  const _LibraryReadingListsFlowState({this.preview});
  

/// The shelf whose preview is open: the summary the list loaded, so
/// the preview needs no second request and the repository stays stateless.
@override final  Shelf? preview;

/// Create a copy of LibraryReadingListsFlowState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LibraryReadingListsFlowStateCopyWith<_LibraryReadingListsFlowState> get copyWith => __$LibraryReadingListsFlowStateCopyWithImpl<_LibraryReadingListsFlowState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LibraryReadingListsFlowState&&(identical(other.preview, preview) || other.preview == preview));
}


@override
int get hashCode {
    return Object.hash(runtimeType,preview);
}

@override
String toString() {
    return 'LibraryReadingListsFlowState(preview: $preview)';
}


}

/// @nodoc
abstract mixin class _$LibraryReadingListsFlowStateCopyWith<$Res> implements $LibraryReadingListsFlowStateCopyWith<$Res> {
  factory _$LibraryReadingListsFlowStateCopyWith(_LibraryReadingListsFlowState value, $Res Function(_LibraryReadingListsFlowState) _then) = __$LibraryReadingListsFlowStateCopyWithImpl;
@override @useResult
$Res call({
 Shelf? preview
});


@override $ShelfCopyWith<$Res>? get preview;

}
/// @nodoc
class __$LibraryReadingListsFlowStateCopyWithImpl<$Res>
    implements _$LibraryReadingListsFlowStateCopyWith<$Res> {
  __$LibraryReadingListsFlowStateCopyWithImpl(this._self, this._then);

  final _LibraryReadingListsFlowState _self;
  final $Res Function(_LibraryReadingListsFlowState) _then;

/// Create a copy of LibraryReadingListsFlowState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? preview = freezed,}) {
  return _then(_LibraryReadingListsFlowState(
preview: freezed == preview ? _self.preview : preview // ignore: cast_nullable_to_non_nullable
as Shelf?,
  ));
}

/// Create a copy of LibraryReadingListsFlowState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ShelfCopyWith<$Res>? get preview {
    if (_self.preview == null) {
    return null;
  }

  return $ShelfCopyWith<$Res>(_self.preview!, (value) {
    return _then(_self.copyWith(preview: value));
  });
}
}

// dart format on
