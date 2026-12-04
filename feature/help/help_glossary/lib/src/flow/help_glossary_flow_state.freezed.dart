// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'help_glossary_flow_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$HelpGlossaryFlowState {

/// The term whose preview is open: the summary the list loaded, so
/// the preview needs no second request and the repository stays stateless.
 Term? get preview;
/// Create a copy of HelpGlossaryFlowState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HelpGlossaryFlowStateCopyWith<HelpGlossaryFlowState> get copyWith => _$HelpGlossaryFlowStateCopyWithImpl<HelpGlossaryFlowState>(this as HelpGlossaryFlowState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as HelpGlossaryFlowState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HelpGlossaryFlowState&&(identical(other.preview, _this.preview) || other.preview == _this.preview));
}


@override
int get hashCode {
  final _this = this as HelpGlossaryFlowState;
  return Object.hash(runtimeType,_this.preview);
}

@override
String toString() {
  final _this = this as HelpGlossaryFlowState;
  return 'HelpGlossaryFlowState(preview: ${_this.preview})';
}


}

/// @nodoc
abstract mixin class $HelpGlossaryFlowStateCopyWith<$Res>  {
  factory $HelpGlossaryFlowStateCopyWith(HelpGlossaryFlowState value, $Res Function(HelpGlossaryFlowState) _then) = _$HelpGlossaryFlowStateCopyWithImpl;
@useResult
$Res call({
 Term? preview
});


$TermCopyWith<$Res>? get preview;

}
/// @nodoc
class _$HelpGlossaryFlowStateCopyWithImpl<$Res>
    implements $HelpGlossaryFlowStateCopyWith<$Res> {
  _$HelpGlossaryFlowStateCopyWithImpl(this._self, this._then);

  final HelpGlossaryFlowState _self;
  final $Res Function(HelpGlossaryFlowState) _then;

/// Create a copy of HelpGlossaryFlowState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? preview = freezed,}) {
  return _then(HelpGlossaryFlowState(
preview: freezed == preview ? _self.preview : preview // ignore: cast_nullable_to_non_nullable
as Term?,
  ));
}
/// Create a copy of HelpGlossaryFlowState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TermCopyWith<$Res>? get preview {
    if (_self.preview == null) {
    return null;
  }

  return $TermCopyWith<$Res>(_self.preview!, (value) {
    return _then(_self.copyWith(preview: value));
  });
}
}


/// Adds pattern-matching-related methods to [HelpGlossaryFlowState].
extension HelpGlossaryFlowStatePatterns on HelpGlossaryFlowState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HelpGlossaryFlowState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HelpGlossaryFlowState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HelpGlossaryFlowState value)  $default,){
final _that = this;
switch (_that) {
case _HelpGlossaryFlowState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HelpGlossaryFlowState value)?  $default,){
final _that = this;
switch (_that) {
case _HelpGlossaryFlowState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Term? preview)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HelpGlossaryFlowState() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Term? preview)  $default,) {final _that = this;
switch (_that) {
case _HelpGlossaryFlowState():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Term? preview)?  $default,) {final _that = this;
switch (_that) {
case _HelpGlossaryFlowState() when $default != null:
return $default(_that.preview);case _:
  return null;

}
}

}

/// @nodoc


class _HelpGlossaryFlowState implements HelpGlossaryFlowState {
  const _HelpGlossaryFlowState({this.preview});
  

/// The term whose preview is open: the summary the list loaded, so
/// the preview needs no second request and the repository stays stateless.
@override final  Term? preview;

/// Create a copy of HelpGlossaryFlowState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HelpGlossaryFlowStateCopyWith<_HelpGlossaryFlowState> get copyWith => __$HelpGlossaryFlowStateCopyWithImpl<_HelpGlossaryFlowState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HelpGlossaryFlowState&&(identical(other.preview, preview) || other.preview == preview));
}


@override
int get hashCode {
    return Object.hash(runtimeType,preview);
}

@override
String toString() {
    return 'HelpGlossaryFlowState(preview: $preview)';
}


}

/// @nodoc
abstract mixin class _$HelpGlossaryFlowStateCopyWith<$Res> implements $HelpGlossaryFlowStateCopyWith<$Res> {
  factory _$HelpGlossaryFlowStateCopyWith(_HelpGlossaryFlowState value, $Res Function(_HelpGlossaryFlowState) _then) = __$HelpGlossaryFlowStateCopyWithImpl;
@override @useResult
$Res call({
 Term? preview
});


@override $TermCopyWith<$Res>? get preview;

}
/// @nodoc
class __$HelpGlossaryFlowStateCopyWithImpl<$Res>
    implements _$HelpGlossaryFlowStateCopyWith<$Res> {
  __$HelpGlossaryFlowStateCopyWithImpl(this._self, this._then);

  final _HelpGlossaryFlowState _self;
  final $Res Function(_HelpGlossaryFlowState) _then;

/// Create a copy of HelpGlossaryFlowState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? preview = freezed,}) {
  return _then(_HelpGlossaryFlowState(
preview: freezed == preview ? _self.preview : preview // ignore: cast_nullable_to_non_nullable
as Term?,
  ));
}

/// Create a copy of HelpGlossaryFlowState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TermCopyWith<$Res>? get preview {
    if (_self.preview == null) {
    return null;
  }

  return $TermCopyWith<$Res>(_self.preview!, (value) {
    return _then(_self.copyWith(preview: value));
  });
}
}

// dart format on
