// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'developer_network_inspector_flow_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DeveloperNetworkInspectorFlowState {

/// The request whose preview is open: the summary the list loaded, so
/// the preview needs no second request and the repository stays stateless.
 Request? get preview;
/// Create a copy of DeveloperNetworkInspectorFlowState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeveloperNetworkInspectorFlowStateCopyWith<DeveloperNetworkInspectorFlowState> get copyWith => _$DeveloperNetworkInspectorFlowStateCopyWithImpl<DeveloperNetworkInspectorFlowState>(this as DeveloperNetworkInspectorFlowState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DeveloperNetworkInspectorFlowState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeveloperNetworkInspectorFlowState&&(identical(other.preview, _this.preview) || other.preview == _this.preview));
}


@override
int get hashCode {
  final _this = this as DeveloperNetworkInspectorFlowState;
  return Object.hash(runtimeType,_this.preview);
}

@override
String toString() {
  final _this = this as DeveloperNetworkInspectorFlowState;
  return 'DeveloperNetworkInspectorFlowState(preview: ${_this.preview})';
}


}

/// @nodoc
abstract mixin class $DeveloperNetworkInspectorFlowStateCopyWith<$Res>  {
  factory $DeveloperNetworkInspectorFlowStateCopyWith(DeveloperNetworkInspectorFlowState value, $Res Function(DeveloperNetworkInspectorFlowState) _then) = _$DeveloperNetworkInspectorFlowStateCopyWithImpl;
@useResult
$Res call({
 Request? preview
});


$RequestCopyWith<$Res>? get preview;

}
/// @nodoc
class _$DeveloperNetworkInspectorFlowStateCopyWithImpl<$Res>
    implements $DeveloperNetworkInspectorFlowStateCopyWith<$Res> {
  _$DeveloperNetworkInspectorFlowStateCopyWithImpl(this._self, this._then);

  final DeveloperNetworkInspectorFlowState _self;
  final $Res Function(DeveloperNetworkInspectorFlowState) _then;

/// Create a copy of DeveloperNetworkInspectorFlowState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? preview = freezed,}) {
  return _then(DeveloperNetworkInspectorFlowState(
preview: freezed == preview ? _self.preview : preview // ignore: cast_nullable_to_non_nullable
as Request?,
  ));
}
/// Create a copy of DeveloperNetworkInspectorFlowState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RequestCopyWith<$Res>? get preview {
    if (_self.preview == null) {
    return null;
  }

  return $RequestCopyWith<$Res>(_self.preview!, (value) {
    return _then(_self.copyWith(preview: value));
  });
}
}


/// Adds pattern-matching-related methods to [DeveloperNetworkInspectorFlowState].
extension DeveloperNetworkInspectorFlowStatePatterns on DeveloperNetworkInspectorFlowState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DeveloperNetworkInspectorFlowState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DeveloperNetworkInspectorFlowState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DeveloperNetworkInspectorFlowState value)  $default,){
final _that = this;
switch (_that) {
case _DeveloperNetworkInspectorFlowState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DeveloperNetworkInspectorFlowState value)?  $default,){
final _that = this;
switch (_that) {
case _DeveloperNetworkInspectorFlowState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Request? preview)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DeveloperNetworkInspectorFlowState() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Request? preview)  $default,) {final _that = this;
switch (_that) {
case _DeveloperNetworkInspectorFlowState():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Request? preview)?  $default,) {final _that = this;
switch (_that) {
case _DeveloperNetworkInspectorFlowState() when $default != null:
return $default(_that.preview);case _:
  return null;

}
}

}

/// @nodoc


class _DeveloperNetworkInspectorFlowState implements DeveloperNetworkInspectorFlowState {
  const _DeveloperNetworkInspectorFlowState({this.preview});
  

/// The request whose preview is open: the summary the list loaded, so
/// the preview needs no second request and the repository stays stateless.
@override final  Request? preview;

/// Create a copy of DeveloperNetworkInspectorFlowState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeveloperNetworkInspectorFlowStateCopyWith<_DeveloperNetworkInspectorFlowState> get copyWith => __$DeveloperNetworkInspectorFlowStateCopyWithImpl<_DeveloperNetworkInspectorFlowState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeveloperNetworkInspectorFlowState&&(identical(other.preview, preview) || other.preview == preview));
}


@override
int get hashCode {
    return Object.hash(runtimeType,preview);
}

@override
String toString() {
    return 'DeveloperNetworkInspectorFlowState(preview: $preview)';
}


}

/// @nodoc
abstract mixin class _$DeveloperNetworkInspectorFlowStateCopyWith<$Res> implements $DeveloperNetworkInspectorFlowStateCopyWith<$Res> {
  factory _$DeveloperNetworkInspectorFlowStateCopyWith(_DeveloperNetworkInspectorFlowState value, $Res Function(_DeveloperNetworkInspectorFlowState) _then) = __$DeveloperNetworkInspectorFlowStateCopyWithImpl;
@override @useResult
$Res call({
 Request? preview
});


@override $RequestCopyWith<$Res>? get preview;

}
/// @nodoc
class __$DeveloperNetworkInspectorFlowStateCopyWithImpl<$Res>
    implements _$DeveloperNetworkInspectorFlowStateCopyWith<$Res> {
  __$DeveloperNetworkInspectorFlowStateCopyWithImpl(this._self, this._then);

  final _DeveloperNetworkInspectorFlowState _self;
  final $Res Function(_DeveloperNetworkInspectorFlowState) _then;

/// Create a copy of DeveloperNetworkInspectorFlowState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? preview = freezed,}) {
  return _then(_DeveloperNetworkInspectorFlowState(
preview: freezed == preview ? _self.preview : preview // ignore: cast_nullable_to_non_nullable
as Request?,
  ));
}

/// Create a copy of DeveloperNetworkInspectorFlowState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RequestCopyWith<$Res>? get preview {
    if (_self.preview == null) {
    return null;
  }

  return $RequestCopyWith<$Res>(_self.preview!, (value) {
    return _then(_self.copyWith(preview: value));
  });
}
}

// dart format on
