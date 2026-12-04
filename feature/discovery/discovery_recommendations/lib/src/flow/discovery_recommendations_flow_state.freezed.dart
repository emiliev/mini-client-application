// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'discovery_recommendations_flow_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DiscoveryRecommendationsFlowState {

/// The run whose preview is open: the summary the list loaded, so
/// the preview needs no second request and the repository stays stateless.
 Run? get preview;
/// Create a copy of DiscoveryRecommendationsFlowState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DiscoveryRecommendationsFlowStateCopyWith<DiscoveryRecommendationsFlowState> get copyWith => _$DiscoveryRecommendationsFlowStateCopyWithImpl<DiscoveryRecommendationsFlowState>(this as DiscoveryRecommendationsFlowState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DiscoveryRecommendationsFlowState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DiscoveryRecommendationsFlowState&&(identical(other.preview, _this.preview) || other.preview == _this.preview));
}


@override
int get hashCode {
  final _this = this as DiscoveryRecommendationsFlowState;
  return Object.hash(runtimeType,_this.preview);
}

@override
String toString() {
  final _this = this as DiscoveryRecommendationsFlowState;
  return 'DiscoveryRecommendationsFlowState(preview: ${_this.preview})';
}


}

/// @nodoc
abstract mixin class $DiscoveryRecommendationsFlowStateCopyWith<$Res>  {
  factory $DiscoveryRecommendationsFlowStateCopyWith(DiscoveryRecommendationsFlowState value, $Res Function(DiscoveryRecommendationsFlowState) _then) = _$DiscoveryRecommendationsFlowStateCopyWithImpl;
@useResult
$Res call({
 Run? preview
});


$RunCopyWith<$Res>? get preview;

}
/// @nodoc
class _$DiscoveryRecommendationsFlowStateCopyWithImpl<$Res>
    implements $DiscoveryRecommendationsFlowStateCopyWith<$Res> {
  _$DiscoveryRecommendationsFlowStateCopyWithImpl(this._self, this._then);

  final DiscoveryRecommendationsFlowState _self;
  final $Res Function(DiscoveryRecommendationsFlowState) _then;

/// Create a copy of DiscoveryRecommendationsFlowState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? preview = freezed,}) {
  return _then(DiscoveryRecommendationsFlowState(
preview: freezed == preview ? _self.preview : preview // ignore: cast_nullable_to_non_nullable
as Run?,
  ));
}
/// Create a copy of DiscoveryRecommendationsFlowState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RunCopyWith<$Res>? get preview {
    if (_self.preview == null) {
    return null;
  }

  return $RunCopyWith<$Res>(_self.preview!, (value) {
    return _then(_self.copyWith(preview: value));
  });
}
}


/// Adds pattern-matching-related methods to [DiscoveryRecommendationsFlowState].
extension DiscoveryRecommendationsFlowStatePatterns on DiscoveryRecommendationsFlowState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DiscoveryRecommendationsFlowState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DiscoveryRecommendationsFlowState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DiscoveryRecommendationsFlowState value)  $default,){
final _that = this;
switch (_that) {
case _DiscoveryRecommendationsFlowState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DiscoveryRecommendationsFlowState value)?  $default,){
final _that = this;
switch (_that) {
case _DiscoveryRecommendationsFlowState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Run? preview)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DiscoveryRecommendationsFlowState() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Run? preview)  $default,) {final _that = this;
switch (_that) {
case _DiscoveryRecommendationsFlowState():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Run? preview)?  $default,) {final _that = this;
switch (_that) {
case _DiscoveryRecommendationsFlowState() when $default != null:
return $default(_that.preview);case _:
  return null;

}
}

}

/// @nodoc


class _DiscoveryRecommendationsFlowState implements DiscoveryRecommendationsFlowState {
  const _DiscoveryRecommendationsFlowState({this.preview});
  

/// The run whose preview is open: the summary the list loaded, so
/// the preview needs no second request and the repository stays stateless.
@override final  Run? preview;

/// Create a copy of DiscoveryRecommendationsFlowState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DiscoveryRecommendationsFlowStateCopyWith<_DiscoveryRecommendationsFlowState> get copyWith => __$DiscoveryRecommendationsFlowStateCopyWithImpl<_DiscoveryRecommendationsFlowState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DiscoveryRecommendationsFlowState&&(identical(other.preview, preview) || other.preview == preview));
}


@override
int get hashCode {
    return Object.hash(runtimeType,preview);
}

@override
String toString() {
    return 'DiscoveryRecommendationsFlowState(preview: $preview)';
}


}

/// @nodoc
abstract mixin class _$DiscoveryRecommendationsFlowStateCopyWith<$Res> implements $DiscoveryRecommendationsFlowStateCopyWith<$Res> {
  factory _$DiscoveryRecommendationsFlowStateCopyWith(_DiscoveryRecommendationsFlowState value, $Res Function(_DiscoveryRecommendationsFlowState) _then) = __$DiscoveryRecommendationsFlowStateCopyWithImpl;
@override @useResult
$Res call({
 Run? preview
});


@override $RunCopyWith<$Res>? get preview;

}
/// @nodoc
class __$DiscoveryRecommendationsFlowStateCopyWithImpl<$Res>
    implements _$DiscoveryRecommendationsFlowStateCopyWith<$Res> {
  __$DiscoveryRecommendationsFlowStateCopyWithImpl(this._self, this._then);

  final _DiscoveryRecommendationsFlowState _self;
  final $Res Function(_DiscoveryRecommendationsFlowState) _then;

/// Create a copy of DiscoveryRecommendationsFlowState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? preview = freezed,}) {
  return _then(_DiscoveryRecommendationsFlowState(
preview: freezed == preview ? _self.preview : preview // ignore: cast_nullable_to_non_nullable
as Run?,
  ));
}

/// Create a copy of DiscoveryRecommendationsFlowState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RunCopyWith<$Res>? get preview {
    if (_self.preview == null) {
    return null;
  }

  return $RunCopyWith<$Res>(_self.preview!, (value) {
    return _then(_self.copyWith(preview: value));
  });
}
}

// dart format on
