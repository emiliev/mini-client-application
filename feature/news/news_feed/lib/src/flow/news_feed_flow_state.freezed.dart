// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'news_feed_flow_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NewsFeedFlowState {

/// The article whose preview is open: the summary the list loaded, so
/// the preview needs no second request and the repository stays stateless.
 Article? get preview;
/// Create a copy of NewsFeedFlowState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NewsFeedFlowStateCopyWith<NewsFeedFlowState> get copyWith => _$NewsFeedFlowStateCopyWithImpl<NewsFeedFlowState>(this as NewsFeedFlowState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as NewsFeedFlowState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NewsFeedFlowState&&(identical(other.preview, _this.preview) || other.preview == _this.preview));
}


@override
int get hashCode {
  final _this = this as NewsFeedFlowState;
  return Object.hash(runtimeType,_this.preview);
}

@override
String toString() {
  final _this = this as NewsFeedFlowState;
  return 'NewsFeedFlowState(preview: ${_this.preview})';
}


}

/// @nodoc
abstract mixin class $NewsFeedFlowStateCopyWith<$Res>  {
  factory $NewsFeedFlowStateCopyWith(NewsFeedFlowState value, $Res Function(NewsFeedFlowState) _then) = _$NewsFeedFlowStateCopyWithImpl;
@useResult
$Res call({
 Article? preview
});


$ArticleCopyWith<$Res>? get preview;

}
/// @nodoc
class _$NewsFeedFlowStateCopyWithImpl<$Res>
    implements $NewsFeedFlowStateCopyWith<$Res> {
  _$NewsFeedFlowStateCopyWithImpl(this._self, this._then);

  final NewsFeedFlowState _self;
  final $Res Function(NewsFeedFlowState) _then;

/// Create a copy of NewsFeedFlowState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? preview = freezed,}) {
  return _then(NewsFeedFlowState(
preview: freezed == preview ? _self.preview : preview // ignore: cast_nullable_to_non_nullable
as Article?,
  ));
}
/// Create a copy of NewsFeedFlowState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ArticleCopyWith<$Res>? get preview {
    if (_self.preview == null) {
    return null;
  }

  return $ArticleCopyWith<$Res>(_self.preview!, (value) {
    return _then(_self.copyWith(preview: value));
  });
}
}


/// Adds pattern-matching-related methods to [NewsFeedFlowState].
extension NewsFeedFlowStatePatterns on NewsFeedFlowState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NewsFeedFlowState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NewsFeedFlowState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NewsFeedFlowState value)  $default,){
final _that = this;
switch (_that) {
case _NewsFeedFlowState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NewsFeedFlowState value)?  $default,){
final _that = this;
switch (_that) {
case _NewsFeedFlowState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Article? preview)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NewsFeedFlowState() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Article? preview)  $default,) {final _that = this;
switch (_that) {
case _NewsFeedFlowState():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Article? preview)?  $default,) {final _that = this;
switch (_that) {
case _NewsFeedFlowState() when $default != null:
return $default(_that.preview);case _:
  return null;

}
}

}

/// @nodoc


class _NewsFeedFlowState implements NewsFeedFlowState {
  const _NewsFeedFlowState({this.preview});
  

/// The article whose preview is open: the summary the list loaded, so
/// the preview needs no second request and the repository stays stateless.
@override final  Article? preview;

/// Create a copy of NewsFeedFlowState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NewsFeedFlowStateCopyWith<_NewsFeedFlowState> get copyWith => __$NewsFeedFlowStateCopyWithImpl<_NewsFeedFlowState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NewsFeedFlowState&&(identical(other.preview, preview) || other.preview == preview));
}


@override
int get hashCode {
    return Object.hash(runtimeType,preview);
}

@override
String toString() {
    return 'NewsFeedFlowState(preview: $preview)';
}


}

/// @nodoc
abstract mixin class _$NewsFeedFlowStateCopyWith<$Res> implements $NewsFeedFlowStateCopyWith<$Res> {
  factory _$NewsFeedFlowStateCopyWith(_NewsFeedFlowState value, $Res Function(_NewsFeedFlowState) _then) = __$NewsFeedFlowStateCopyWithImpl;
@override @useResult
$Res call({
 Article? preview
});


@override $ArticleCopyWith<$Res>? get preview;

}
/// @nodoc
class __$NewsFeedFlowStateCopyWithImpl<$Res>
    implements _$NewsFeedFlowStateCopyWith<$Res> {
  __$NewsFeedFlowStateCopyWithImpl(this._self, this._then);

  final _NewsFeedFlowState _self;
  final $Res Function(_NewsFeedFlowState) _then;

/// Create a copy of NewsFeedFlowState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? preview = freezed,}) {
  return _then(_NewsFeedFlowState(
preview: freezed == preview ? _self.preview : preview // ignore: cast_nullable_to_non_nullable
as Article?,
  ));
}

/// Create a copy of NewsFeedFlowState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ArticleCopyWith<$Res>? get preview {
    if (_self.preview == null) {
    return null;
  }

  return $ArticleCopyWith<$Res>(_self.preview!, (value) {
    return _then(_self.copyWith(preview: value));
  });
}
}

// dart format on
