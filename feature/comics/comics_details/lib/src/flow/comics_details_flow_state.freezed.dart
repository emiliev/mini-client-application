// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'comics_details_flow_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ComicsDetailsFlowState {

/// The comic the flow opened on (`/comics/:id`); the flow starts from
/// the id alone (plan 01 §4.4).
 ComicId get comicId;/// The loaded comic whose cover page is open: the cover page needs no
/// second request, and the repository stays stateless.
 Comic? get cover;
/// Create a copy of ComicsDetailsFlowState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ComicsDetailsFlowStateCopyWith<ComicsDetailsFlowState> get copyWith => _$ComicsDetailsFlowStateCopyWithImpl<ComicsDetailsFlowState>(this as ComicsDetailsFlowState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ComicsDetailsFlowState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ComicsDetailsFlowState&&(identical(other.comicId, _this.comicId) || other.comicId == _this.comicId)&&(identical(other.cover, _this.cover) || other.cover == _this.cover));
}


@override
int get hashCode {
  final _this = this as ComicsDetailsFlowState;
  return Object.hash(runtimeType,_this.comicId,_this.cover);
}

@override
String toString() {
  final _this = this as ComicsDetailsFlowState;
  return 'ComicsDetailsFlowState(comicId: ${_this.comicId}, cover: ${_this.cover})';
}


}

/// @nodoc
abstract mixin class $ComicsDetailsFlowStateCopyWith<$Res>  {
  factory $ComicsDetailsFlowStateCopyWith(ComicsDetailsFlowState value, $Res Function(ComicsDetailsFlowState) _then) = _$ComicsDetailsFlowStateCopyWithImpl;
@useResult
$Res call({
 ComicId comicId, Comic? cover
});


$ComicCopyWith<$Res>? get cover;

}
/// @nodoc
class _$ComicsDetailsFlowStateCopyWithImpl<$Res>
    implements $ComicsDetailsFlowStateCopyWith<$Res> {
  _$ComicsDetailsFlowStateCopyWithImpl(this._self, this._then);

  final ComicsDetailsFlowState _self;
  final $Res Function(ComicsDetailsFlowState) _then;

/// Create a copy of ComicsDetailsFlowState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? comicId = null,Object? cover = freezed,}) {
  return _then(ComicsDetailsFlowState(
comicId: null == comicId ? _self.comicId : comicId // ignore: cast_nullable_to_non_nullable
as ComicId,cover: freezed == cover ? _self.cover : cover // ignore: cast_nullable_to_non_nullable
as Comic?,
  ));
}
/// Create a copy of ComicsDetailsFlowState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ComicCopyWith<$Res>? get cover {
    if (_self.cover == null) {
    return null;
  }

  return $ComicCopyWith<$Res>(_self.cover!, (value) {
    return _then(_self.copyWith(cover: value));
  });
}
}


/// Adds pattern-matching-related methods to [ComicsDetailsFlowState].
extension ComicsDetailsFlowStatePatterns on ComicsDetailsFlowState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ComicsDetailsFlowState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ComicsDetailsFlowState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ComicsDetailsFlowState value)  $default,){
final _that = this;
switch (_that) {
case _ComicsDetailsFlowState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ComicsDetailsFlowState value)?  $default,){
final _that = this;
switch (_that) {
case _ComicsDetailsFlowState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ComicId comicId,  Comic? cover)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ComicsDetailsFlowState() when $default != null:
return $default(_that.comicId,_that.cover);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ComicId comicId,  Comic? cover)  $default,) {final _that = this;
switch (_that) {
case _ComicsDetailsFlowState():
return $default(_that.comicId,_that.cover);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ComicId comicId,  Comic? cover)?  $default,) {final _that = this;
switch (_that) {
case _ComicsDetailsFlowState() when $default != null:
return $default(_that.comicId,_that.cover);case _:
  return null;

}
}

}

/// @nodoc


class _ComicsDetailsFlowState implements ComicsDetailsFlowState {
  const _ComicsDetailsFlowState({required this.comicId, this.cover});
  

/// The comic the flow opened on (`/comics/:id`); the flow starts from
/// the id alone (plan 01 §4.4).
@override final  ComicId comicId;
/// The loaded comic whose cover page is open: the cover page needs no
/// second request, and the repository stays stateless.
@override final  Comic? cover;

/// Create a copy of ComicsDetailsFlowState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ComicsDetailsFlowStateCopyWith<_ComicsDetailsFlowState> get copyWith => __$ComicsDetailsFlowStateCopyWithImpl<_ComicsDetailsFlowState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ComicsDetailsFlowState&&(identical(other.comicId, comicId) || other.comicId == comicId)&&(identical(other.cover, cover) || other.cover == cover));
}


@override
int get hashCode {
    return Object.hash(runtimeType,comicId,cover);
}

@override
String toString() {
    return 'ComicsDetailsFlowState(comicId: $comicId, cover: $cover)';
}


}

/// @nodoc
abstract mixin class _$ComicsDetailsFlowStateCopyWith<$Res> implements $ComicsDetailsFlowStateCopyWith<$Res> {
  factory _$ComicsDetailsFlowStateCopyWith(_ComicsDetailsFlowState value, $Res Function(_ComicsDetailsFlowState) _then) = __$ComicsDetailsFlowStateCopyWithImpl;
@override @useResult
$Res call({
 ComicId comicId, Comic? cover
});


@override $ComicCopyWith<$Res>? get cover;

}
/// @nodoc
class __$ComicsDetailsFlowStateCopyWithImpl<$Res>
    implements _$ComicsDetailsFlowStateCopyWith<$Res> {
  __$ComicsDetailsFlowStateCopyWithImpl(this._self, this._then);

  final _ComicsDetailsFlowState _self;
  final $Res Function(_ComicsDetailsFlowState) _then;

/// Create a copy of ComicsDetailsFlowState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? comicId = null,Object? cover = freezed,}) {
  return _then(_ComicsDetailsFlowState(
comicId: null == comicId ? _self.comicId : comicId // ignore: cast_nullable_to_non_nullable
as ComicId,cover: freezed == cover ? _self.cover : cover // ignore: cast_nullable_to_non_nullable
as Comic?,
  ));
}

/// Create a copy of ComicsDetailsFlowState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ComicCopyWith<$Res>? get cover {
    if (_self.cover == null) {
    return null;
  }

  return $ComicCopyWith<$Res>(_self.cover!, (value) {
    return _then(_self.copyWith(cover: value));
  });
}
}

// dart format on
