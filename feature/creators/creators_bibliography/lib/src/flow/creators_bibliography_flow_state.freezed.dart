// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'creators_bibliography_flow_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CreatorsBibliographyFlowState {

/// The issue whose preview is open: the summary the list loaded, so
/// the preview needs no second request and the repository stays stateless.
 Issue? get preview;
/// Create a copy of CreatorsBibliographyFlowState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreatorsBibliographyFlowStateCopyWith<CreatorsBibliographyFlowState> get copyWith => _$CreatorsBibliographyFlowStateCopyWithImpl<CreatorsBibliographyFlowState>(this as CreatorsBibliographyFlowState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CreatorsBibliographyFlowState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreatorsBibliographyFlowState&&(identical(other.preview, _this.preview) || other.preview == _this.preview));
}


@override
int get hashCode {
  final _this = this as CreatorsBibliographyFlowState;
  return Object.hash(runtimeType,_this.preview);
}

@override
String toString() {
  final _this = this as CreatorsBibliographyFlowState;
  return 'CreatorsBibliographyFlowState(preview: ${_this.preview})';
}


}

/// @nodoc
abstract mixin class $CreatorsBibliographyFlowStateCopyWith<$Res>  {
  factory $CreatorsBibliographyFlowStateCopyWith(CreatorsBibliographyFlowState value, $Res Function(CreatorsBibliographyFlowState) _then) = _$CreatorsBibliographyFlowStateCopyWithImpl;
@useResult
$Res call({
 Issue? preview
});


$IssueCopyWith<$Res>? get preview;

}
/// @nodoc
class _$CreatorsBibliographyFlowStateCopyWithImpl<$Res>
    implements $CreatorsBibliographyFlowStateCopyWith<$Res> {
  _$CreatorsBibliographyFlowStateCopyWithImpl(this._self, this._then);

  final CreatorsBibliographyFlowState _self;
  final $Res Function(CreatorsBibliographyFlowState) _then;

/// Create a copy of CreatorsBibliographyFlowState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? preview = freezed,}) {
  return _then(CreatorsBibliographyFlowState(
preview: freezed == preview ? _self.preview : preview // ignore: cast_nullable_to_non_nullable
as Issue?,
  ));
}
/// Create a copy of CreatorsBibliographyFlowState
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


/// Adds pattern-matching-related methods to [CreatorsBibliographyFlowState].
extension CreatorsBibliographyFlowStatePatterns on CreatorsBibliographyFlowState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreatorsBibliographyFlowState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreatorsBibliographyFlowState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreatorsBibliographyFlowState value)  $default,){
final _that = this;
switch (_that) {
case _CreatorsBibliographyFlowState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreatorsBibliographyFlowState value)?  $default,){
final _that = this;
switch (_that) {
case _CreatorsBibliographyFlowState() when $default != null:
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
case _CreatorsBibliographyFlowState() when $default != null:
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
case _CreatorsBibliographyFlowState():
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
case _CreatorsBibliographyFlowState() when $default != null:
return $default(_that.preview);case _:
  return null;

}
}

}

/// @nodoc


class _CreatorsBibliographyFlowState implements CreatorsBibliographyFlowState {
  const _CreatorsBibliographyFlowState({this.preview});
  

/// The issue whose preview is open: the summary the list loaded, so
/// the preview needs no second request and the repository stays stateless.
@override final  Issue? preview;

/// Create a copy of CreatorsBibliographyFlowState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreatorsBibliographyFlowStateCopyWith<_CreatorsBibliographyFlowState> get copyWith => __$CreatorsBibliographyFlowStateCopyWithImpl<_CreatorsBibliographyFlowState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreatorsBibliographyFlowState&&(identical(other.preview, preview) || other.preview == preview));
}


@override
int get hashCode {
    return Object.hash(runtimeType,preview);
}

@override
String toString() {
    return 'CreatorsBibliographyFlowState(preview: $preview)';
}


}

/// @nodoc
abstract mixin class _$CreatorsBibliographyFlowStateCopyWith<$Res> implements $CreatorsBibliographyFlowStateCopyWith<$Res> {
  factory _$CreatorsBibliographyFlowStateCopyWith(_CreatorsBibliographyFlowState value, $Res Function(_CreatorsBibliographyFlowState) _then) = __$CreatorsBibliographyFlowStateCopyWithImpl;
@override @useResult
$Res call({
 Issue? preview
});


@override $IssueCopyWith<$Res>? get preview;

}
/// @nodoc
class __$CreatorsBibliographyFlowStateCopyWithImpl<$Res>
    implements _$CreatorsBibliographyFlowStateCopyWith<$Res> {
  __$CreatorsBibliographyFlowStateCopyWithImpl(this._self, this._then);

  final _CreatorsBibliographyFlowState _self;
  final $Res Function(_CreatorsBibliographyFlowState) _then;

/// Create a copy of CreatorsBibliographyFlowState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? preview = freezed,}) {
  return _then(_CreatorsBibliographyFlowState(
preview: freezed == preview ? _self.preview : preview // ignore: cast_nullable_to_non_nullable
as Issue?,
  ));
}

/// Create a copy of CreatorsBibliographyFlowState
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
