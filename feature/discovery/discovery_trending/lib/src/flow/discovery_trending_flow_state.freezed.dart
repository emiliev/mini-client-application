// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'discovery_trending_flow_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DiscoveryTrendingFlowState {

/// The issue whose preview is open: the summary the list loaded, so
/// the preview needs no second request and the repository stays stateless.
 Issue? get preview;
/// Create a copy of DiscoveryTrendingFlowState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DiscoveryTrendingFlowStateCopyWith<DiscoveryTrendingFlowState> get copyWith => _$DiscoveryTrendingFlowStateCopyWithImpl<DiscoveryTrendingFlowState>(this as DiscoveryTrendingFlowState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DiscoveryTrendingFlowState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DiscoveryTrendingFlowState&&(identical(other.preview, _this.preview) || other.preview == _this.preview));
}


@override
int get hashCode {
  final _this = this as DiscoveryTrendingFlowState;
  return Object.hash(runtimeType,_this.preview);
}

@override
String toString() {
  final _this = this as DiscoveryTrendingFlowState;
  return 'DiscoveryTrendingFlowState(preview: ${_this.preview})';
}


}

/// @nodoc
abstract mixin class $DiscoveryTrendingFlowStateCopyWith<$Res>  {
  factory $DiscoveryTrendingFlowStateCopyWith(DiscoveryTrendingFlowState value, $Res Function(DiscoveryTrendingFlowState) _then) = _$DiscoveryTrendingFlowStateCopyWithImpl;
@useResult
$Res call({
 Issue? preview
});


$IssueCopyWith<$Res>? get preview;

}
/// @nodoc
class _$DiscoveryTrendingFlowStateCopyWithImpl<$Res>
    implements $DiscoveryTrendingFlowStateCopyWith<$Res> {
  _$DiscoveryTrendingFlowStateCopyWithImpl(this._self, this._then);

  final DiscoveryTrendingFlowState _self;
  final $Res Function(DiscoveryTrendingFlowState) _then;

/// Create a copy of DiscoveryTrendingFlowState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? preview = freezed,}) {
  return _then(DiscoveryTrendingFlowState(
preview: freezed == preview ? _self.preview : preview // ignore: cast_nullable_to_non_nullable
as Issue?,
  ));
}
/// Create a copy of DiscoveryTrendingFlowState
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


/// Adds pattern-matching-related methods to [DiscoveryTrendingFlowState].
extension DiscoveryTrendingFlowStatePatterns on DiscoveryTrendingFlowState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DiscoveryTrendingFlowState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DiscoveryTrendingFlowState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DiscoveryTrendingFlowState value)  $default,){
final _that = this;
switch (_that) {
case _DiscoveryTrendingFlowState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DiscoveryTrendingFlowState value)?  $default,){
final _that = this;
switch (_that) {
case _DiscoveryTrendingFlowState() when $default != null:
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
case _DiscoveryTrendingFlowState() when $default != null:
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
case _DiscoveryTrendingFlowState():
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
case _DiscoveryTrendingFlowState() when $default != null:
return $default(_that.preview);case _:
  return null;

}
}

}

/// @nodoc


class _DiscoveryTrendingFlowState implements DiscoveryTrendingFlowState {
  const _DiscoveryTrendingFlowState({this.preview});
  

/// The issue whose preview is open: the summary the list loaded, so
/// the preview needs no second request and the repository stays stateless.
@override final  Issue? preview;

/// Create a copy of DiscoveryTrendingFlowState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DiscoveryTrendingFlowStateCopyWith<_DiscoveryTrendingFlowState> get copyWith => __$DiscoveryTrendingFlowStateCopyWithImpl<_DiscoveryTrendingFlowState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DiscoveryTrendingFlowState&&(identical(other.preview, preview) || other.preview == preview));
}


@override
int get hashCode {
    return Object.hash(runtimeType,preview);
}

@override
String toString() {
    return 'DiscoveryTrendingFlowState(preview: $preview)';
}


}

/// @nodoc
abstract mixin class _$DiscoveryTrendingFlowStateCopyWith<$Res> implements $DiscoveryTrendingFlowStateCopyWith<$Res> {
  factory _$DiscoveryTrendingFlowStateCopyWith(_DiscoveryTrendingFlowState value, $Res Function(_DiscoveryTrendingFlowState) _then) = __$DiscoveryTrendingFlowStateCopyWithImpl;
@override @useResult
$Res call({
 Issue? preview
});


@override $IssueCopyWith<$Res>? get preview;

}
/// @nodoc
class __$DiscoveryTrendingFlowStateCopyWithImpl<$Res>
    implements _$DiscoveryTrendingFlowStateCopyWith<$Res> {
  __$DiscoveryTrendingFlowStateCopyWithImpl(this._self, this._then);

  final _DiscoveryTrendingFlowState _self;
  final $Res Function(_DiscoveryTrendingFlowState) _then;

/// Create a copy of DiscoveryTrendingFlowState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? preview = freezed,}) {
  return _then(_DiscoveryTrendingFlowState(
preview: freezed == preview ? _self.preview : preview // ignore: cast_nullable_to_non_nullable
as Issue?,
  ));
}

/// Create a copy of DiscoveryTrendingFlowState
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
