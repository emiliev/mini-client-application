// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'locations_list_flow_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LocationsListFlowState {

/// The location whose preview is open: the summary the list loaded, so
/// the preview needs no second request and the repository stays stateless.
 Location? get preview;
/// Create a copy of LocationsListFlowState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LocationsListFlowStateCopyWith<LocationsListFlowState> get copyWith => _$LocationsListFlowStateCopyWithImpl<LocationsListFlowState>(this as LocationsListFlowState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as LocationsListFlowState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LocationsListFlowState&&(identical(other.preview, _this.preview) || other.preview == _this.preview));
}


@override
int get hashCode {
  final _this = this as LocationsListFlowState;
  return Object.hash(runtimeType,_this.preview);
}

@override
String toString() {
  final _this = this as LocationsListFlowState;
  return 'LocationsListFlowState(preview: ${_this.preview})';
}


}

/// @nodoc
abstract mixin class $LocationsListFlowStateCopyWith<$Res>  {
  factory $LocationsListFlowStateCopyWith(LocationsListFlowState value, $Res Function(LocationsListFlowState) _then) = _$LocationsListFlowStateCopyWithImpl;
@useResult
$Res call({
 Location? preview
});


$LocationCopyWith<$Res>? get preview;

}
/// @nodoc
class _$LocationsListFlowStateCopyWithImpl<$Res>
    implements $LocationsListFlowStateCopyWith<$Res> {
  _$LocationsListFlowStateCopyWithImpl(this._self, this._then);

  final LocationsListFlowState _self;
  final $Res Function(LocationsListFlowState) _then;

/// Create a copy of LocationsListFlowState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? preview = freezed,}) {
  return _then(LocationsListFlowState(
preview: freezed == preview ? _self.preview : preview // ignore: cast_nullable_to_non_nullable
as Location?,
  ));
}
/// Create a copy of LocationsListFlowState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocationCopyWith<$Res>? get preview {
    if (_self.preview == null) {
    return null;
  }

  return $LocationCopyWith<$Res>(_self.preview!, (value) {
    return _then(_self.copyWith(preview: value));
  });
}
}


/// Adds pattern-matching-related methods to [LocationsListFlowState].
extension LocationsListFlowStatePatterns on LocationsListFlowState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LocationsListFlowState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LocationsListFlowState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LocationsListFlowState value)  $default,){
final _that = this;
switch (_that) {
case _LocationsListFlowState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LocationsListFlowState value)?  $default,){
final _that = this;
switch (_that) {
case _LocationsListFlowState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Location? preview)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LocationsListFlowState() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Location? preview)  $default,) {final _that = this;
switch (_that) {
case _LocationsListFlowState():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Location? preview)?  $default,) {final _that = this;
switch (_that) {
case _LocationsListFlowState() when $default != null:
return $default(_that.preview);case _:
  return null;

}
}

}

/// @nodoc


class _LocationsListFlowState implements LocationsListFlowState {
  const _LocationsListFlowState({this.preview});
  

/// The location whose preview is open: the summary the list loaded, so
/// the preview needs no second request and the repository stays stateless.
@override final  Location? preview;

/// Create a copy of LocationsListFlowState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LocationsListFlowStateCopyWith<_LocationsListFlowState> get copyWith => __$LocationsListFlowStateCopyWithImpl<_LocationsListFlowState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LocationsListFlowState&&(identical(other.preview, preview) || other.preview == preview));
}


@override
int get hashCode {
    return Object.hash(runtimeType,preview);
}

@override
String toString() {
    return 'LocationsListFlowState(preview: $preview)';
}


}

/// @nodoc
abstract mixin class _$LocationsListFlowStateCopyWith<$Res> implements $LocationsListFlowStateCopyWith<$Res> {
  factory _$LocationsListFlowStateCopyWith(_LocationsListFlowState value, $Res Function(_LocationsListFlowState) _then) = __$LocationsListFlowStateCopyWithImpl;
@override @useResult
$Res call({
 Location? preview
});


@override $LocationCopyWith<$Res>? get preview;

}
/// @nodoc
class __$LocationsListFlowStateCopyWithImpl<$Res>
    implements _$LocationsListFlowStateCopyWith<$Res> {
  __$LocationsListFlowStateCopyWithImpl(this._self, this._then);

  final _LocationsListFlowState _self;
  final $Res Function(_LocationsListFlowState) _then;

/// Create a copy of LocationsListFlowState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? preview = freezed,}) {
  return _then(_LocationsListFlowState(
preview: freezed == preview ? _self.preview : preview // ignore: cast_nullable_to_non_nullable
as Location?,
  ));
}

/// Create a copy of LocationsListFlowState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocationCopyWith<$Res>? get preview {
    if (_self.preview == null) {
    return null;
  }

  return $LocationCopyWith<$Res>(_self.preview!, (value) {
    return _then(_self.copyWith(preview: value));
  });
}
}

// dart format on
