// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'library_favourites_flow_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LibraryFavouritesFlowState {

/// The favourite whose preview is open: the summary the list loaded, so
/// the preview needs no second request and the repository stays stateless.
 Favourite? get preview;
/// Create a copy of LibraryFavouritesFlowState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LibraryFavouritesFlowStateCopyWith<LibraryFavouritesFlowState> get copyWith => _$LibraryFavouritesFlowStateCopyWithImpl<LibraryFavouritesFlowState>(this as LibraryFavouritesFlowState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as LibraryFavouritesFlowState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LibraryFavouritesFlowState&&(identical(other.preview, _this.preview) || other.preview == _this.preview));
}


@override
int get hashCode {
  final _this = this as LibraryFavouritesFlowState;
  return Object.hash(runtimeType,_this.preview);
}

@override
String toString() {
  final _this = this as LibraryFavouritesFlowState;
  return 'LibraryFavouritesFlowState(preview: ${_this.preview})';
}


}

/// @nodoc
abstract mixin class $LibraryFavouritesFlowStateCopyWith<$Res>  {
  factory $LibraryFavouritesFlowStateCopyWith(LibraryFavouritesFlowState value, $Res Function(LibraryFavouritesFlowState) _then) = _$LibraryFavouritesFlowStateCopyWithImpl;
@useResult
$Res call({
 Favourite? preview
});


$FavouriteCopyWith<$Res>? get preview;

}
/// @nodoc
class _$LibraryFavouritesFlowStateCopyWithImpl<$Res>
    implements $LibraryFavouritesFlowStateCopyWith<$Res> {
  _$LibraryFavouritesFlowStateCopyWithImpl(this._self, this._then);

  final LibraryFavouritesFlowState _self;
  final $Res Function(LibraryFavouritesFlowState) _then;

/// Create a copy of LibraryFavouritesFlowState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? preview = freezed,}) {
  return _then(LibraryFavouritesFlowState(
preview: freezed == preview ? _self.preview : preview // ignore: cast_nullable_to_non_nullable
as Favourite?,
  ));
}
/// Create a copy of LibraryFavouritesFlowState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FavouriteCopyWith<$Res>? get preview {
    if (_self.preview == null) {
    return null;
  }

  return $FavouriteCopyWith<$Res>(_self.preview!, (value) {
    return _then(_self.copyWith(preview: value));
  });
}
}


/// Adds pattern-matching-related methods to [LibraryFavouritesFlowState].
extension LibraryFavouritesFlowStatePatterns on LibraryFavouritesFlowState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LibraryFavouritesFlowState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LibraryFavouritesFlowState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LibraryFavouritesFlowState value)  $default,){
final _that = this;
switch (_that) {
case _LibraryFavouritesFlowState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LibraryFavouritesFlowState value)?  $default,){
final _that = this;
switch (_that) {
case _LibraryFavouritesFlowState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Favourite? preview)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LibraryFavouritesFlowState() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Favourite? preview)  $default,) {final _that = this;
switch (_that) {
case _LibraryFavouritesFlowState():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Favourite? preview)?  $default,) {final _that = this;
switch (_that) {
case _LibraryFavouritesFlowState() when $default != null:
return $default(_that.preview);case _:
  return null;

}
}

}

/// @nodoc


class _LibraryFavouritesFlowState implements LibraryFavouritesFlowState {
  const _LibraryFavouritesFlowState({this.preview});
  

/// The favourite whose preview is open: the summary the list loaded, so
/// the preview needs no second request and the repository stays stateless.
@override final  Favourite? preview;

/// Create a copy of LibraryFavouritesFlowState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LibraryFavouritesFlowStateCopyWith<_LibraryFavouritesFlowState> get copyWith => __$LibraryFavouritesFlowStateCopyWithImpl<_LibraryFavouritesFlowState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LibraryFavouritesFlowState&&(identical(other.preview, preview) || other.preview == preview));
}


@override
int get hashCode {
    return Object.hash(runtimeType,preview);
}

@override
String toString() {
    return 'LibraryFavouritesFlowState(preview: $preview)';
}


}

/// @nodoc
abstract mixin class _$LibraryFavouritesFlowStateCopyWith<$Res> implements $LibraryFavouritesFlowStateCopyWith<$Res> {
  factory _$LibraryFavouritesFlowStateCopyWith(_LibraryFavouritesFlowState value, $Res Function(_LibraryFavouritesFlowState) _then) = __$LibraryFavouritesFlowStateCopyWithImpl;
@override @useResult
$Res call({
 Favourite? preview
});


@override $FavouriteCopyWith<$Res>? get preview;

}
/// @nodoc
class __$LibraryFavouritesFlowStateCopyWithImpl<$Res>
    implements _$LibraryFavouritesFlowStateCopyWith<$Res> {
  __$LibraryFavouritesFlowStateCopyWithImpl(this._self, this._then);

  final _LibraryFavouritesFlowState _self;
  final $Res Function(_LibraryFavouritesFlowState) _then;

/// Create a copy of LibraryFavouritesFlowState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? preview = freezed,}) {
  return _then(_LibraryFavouritesFlowState(
preview: freezed == preview ? _self.preview : preview // ignore: cast_nullable_to_non_nullable
as Favourite?,
  ));
}

/// Create a copy of LibraryFavouritesFlowState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FavouriteCopyWith<$Res>? get preview {
    if (_self.preview == null) {
    return null;
  }

  return $FavouriteCopyWith<$Res>(_self.preview!, (value) {
    return _then(_self.copyWith(preview: value));
  });
}
}

// dart format on
