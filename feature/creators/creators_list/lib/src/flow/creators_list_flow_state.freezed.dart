// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'creators_list_flow_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CreatorsListFlowState {

/// The creator whose preview is open: the summary the list loaded, so
/// the preview needs no second request and the repository stays stateless.
 Creator? get preview;
/// Create a copy of CreatorsListFlowState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreatorsListFlowStateCopyWith<CreatorsListFlowState> get copyWith => _$CreatorsListFlowStateCopyWithImpl<CreatorsListFlowState>(this as CreatorsListFlowState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CreatorsListFlowState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreatorsListFlowState&&(identical(other.preview, _this.preview) || other.preview == _this.preview));
}


@override
int get hashCode {
  final _this = this as CreatorsListFlowState;
  return Object.hash(runtimeType,_this.preview);
}

@override
String toString() {
  final _this = this as CreatorsListFlowState;
  return 'CreatorsListFlowState(preview: ${_this.preview})';
}


}

/// @nodoc
abstract mixin class $CreatorsListFlowStateCopyWith<$Res>  {
  factory $CreatorsListFlowStateCopyWith(CreatorsListFlowState value, $Res Function(CreatorsListFlowState) _then) = _$CreatorsListFlowStateCopyWithImpl;
@useResult
$Res call({
 Creator? preview
});


$CreatorCopyWith<$Res>? get preview;

}
/// @nodoc
class _$CreatorsListFlowStateCopyWithImpl<$Res>
    implements $CreatorsListFlowStateCopyWith<$Res> {
  _$CreatorsListFlowStateCopyWithImpl(this._self, this._then);

  final CreatorsListFlowState _self;
  final $Res Function(CreatorsListFlowState) _then;

/// Create a copy of CreatorsListFlowState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? preview = freezed,}) {
  return _then(CreatorsListFlowState(
preview: freezed == preview ? _self.preview : preview // ignore: cast_nullable_to_non_nullable
as Creator?,
  ));
}
/// Create a copy of CreatorsListFlowState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CreatorCopyWith<$Res>? get preview {
    if (_self.preview == null) {
    return null;
  }

  return $CreatorCopyWith<$Res>(_self.preview!, (value) {
    return _then(_self.copyWith(preview: value));
  });
}
}


/// Adds pattern-matching-related methods to [CreatorsListFlowState].
extension CreatorsListFlowStatePatterns on CreatorsListFlowState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreatorsListFlowState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreatorsListFlowState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreatorsListFlowState value)  $default,){
final _that = this;
switch (_that) {
case _CreatorsListFlowState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreatorsListFlowState value)?  $default,){
final _that = this;
switch (_that) {
case _CreatorsListFlowState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Creator? preview)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreatorsListFlowState() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Creator? preview)  $default,) {final _that = this;
switch (_that) {
case _CreatorsListFlowState():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Creator? preview)?  $default,) {final _that = this;
switch (_that) {
case _CreatorsListFlowState() when $default != null:
return $default(_that.preview);case _:
  return null;

}
}

}

/// @nodoc


class _CreatorsListFlowState implements CreatorsListFlowState {
  const _CreatorsListFlowState({this.preview});
  

/// The creator whose preview is open: the summary the list loaded, so
/// the preview needs no second request and the repository stays stateless.
@override final  Creator? preview;

/// Create a copy of CreatorsListFlowState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreatorsListFlowStateCopyWith<_CreatorsListFlowState> get copyWith => __$CreatorsListFlowStateCopyWithImpl<_CreatorsListFlowState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreatorsListFlowState&&(identical(other.preview, preview) || other.preview == preview));
}


@override
int get hashCode {
    return Object.hash(runtimeType,preview);
}

@override
String toString() {
    return 'CreatorsListFlowState(preview: $preview)';
}


}

/// @nodoc
abstract mixin class _$CreatorsListFlowStateCopyWith<$Res> implements $CreatorsListFlowStateCopyWith<$Res> {
  factory _$CreatorsListFlowStateCopyWith(_CreatorsListFlowState value, $Res Function(_CreatorsListFlowState) _then) = __$CreatorsListFlowStateCopyWithImpl;
@override @useResult
$Res call({
 Creator? preview
});


@override $CreatorCopyWith<$Res>? get preview;

}
/// @nodoc
class __$CreatorsListFlowStateCopyWithImpl<$Res>
    implements _$CreatorsListFlowStateCopyWith<$Res> {
  __$CreatorsListFlowStateCopyWithImpl(this._self, this._then);

  final _CreatorsListFlowState _self;
  final $Res Function(_CreatorsListFlowState) _then;

/// Create a copy of CreatorsListFlowState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? preview = freezed,}) {
  return _then(_CreatorsListFlowState(
preview: freezed == preview ? _self.preview : preview // ignore: cast_nullable_to_non_nullable
as Creator?,
  ));
}

/// Create a copy of CreatorsListFlowState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CreatorCopyWith<$Res>? get preview {
    if (_self.preview == null) {
    return null;
  }

  return $CreatorCopyWith<$Res>(_self.preview!, (value) {
    return _then(_self.copyWith(preview: value));
  });
}
}

// dart format on
