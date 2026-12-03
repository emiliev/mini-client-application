// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'settings_appearance_flow_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SettingsAppearanceFlowState {

/// The "About themes" explainer is open above the settings.
 bool get aboutOpen;
/// Create a copy of SettingsAppearanceFlowState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SettingsAppearanceFlowStateCopyWith<SettingsAppearanceFlowState> get copyWith => _$SettingsAppearanceFlowStateCopyWithImpl<SettingsAppearanceFlowState>(this as SettingsAppearanceFlowState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SettingsAppearanceFlowState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SettingsAppearanceFlowState&&(identical(other.aboutOpen, _this.aboutOpen) || other.aboutOpen == _this.aboutOpen));
}


@override
int get hashCode {
  final _this = this as SettingsAppearanceFlowState;
  return Object.hash(runtimeType,_this.aboutOpen);
}

@override
String toString() {
  final _this = this as SettingsAppearanceFlowState;
  return 'SettingsAppearanceFlowState(aboutOpen: ${_this.aboutOpen})';
}


}

/// @nodoc
abstract mixin class $SettingsAppearanceFlowStateCopyWith<$Res>  {
  factory $SettingsAppearanceFlowStateCopyWith(SettingsAppearanceFlowState value, $Res Function(SettingsAppearanceFlowState) _then) = _$SettingsAppearanceFlowStateCopyWithImpl;
@useResult
$Res call({
 bool aboutOpen
});




}
/// @nodoc
class _$SettingsAppearanceFlowStateCopyWithImpl<$Res>
    implements $SettingsAppearanceFlowStateCopyWith<$Res> {
  _$SettingsAppearanceFlowStateCopyWithImpl(this._self, this._then);

  final SettingsAppearanceFlowState _self;
  final $Res Function(SettingsAppearanceFlowState) _then;

/// Create a copy of SettingsAppearanceFlowState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? aboutOpen = null,}) {
  return _then(SettingsAppearanceFlowState(
aboutOpen: null == aboutOpen ? _self.aboutOpen : aboutOpen // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [SettingsAppearanceFlowState].
extension SettingsAppearanceFlowStatePatterns on SettingsAppearanceFlowState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SettingsAppearanceFlowState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SettingsAppearanceFlowState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SettingsAppearanceFlowState value)  $default,){
final _that = this;
switch (_that) {
case _SettingsAppearanceFlowState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SettingsAppearanceFlowState value)?  $default,){
final _that = this;
switch (_that) {
case _SettingsAppearanceFlowState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool aboutOpen)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SettingsAppearanceFlowState() when $default != null:
return $default(_that.aboutOpen);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool aboutOpen)  $default,) {final _that = this;
switch (_that) {
case _SettingsAppearanceFlowState():
return $default(_that.aboutOpen);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool aboutOpen)?  $default,) {final _that = this;
switch (_that) {
case _SettingsAppearanceFlowState() when $default != null:
return $default(_that.aboutOpen);case _:
  return null;

}
}

}

/// @nodoc


class _SettingsAppearanceFlowState implements SettingsAppearanceFlowState {
  const _SettingsAppearanceFlowState({this.aboutOpen = false});
  

/// The "About themes" explainer is open above the settings.
@override@JsonKey() final  bool aboutOpen;

/// Create a copy of SettingsAppearanceFlowState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SettingsAppearanceFlowStateCopyWith<_SettingsAppearanceFlowState> get copyWith => __$SettingsAppearanceFlowStateCopyWithImpl<_SettingsAppearanceFlowState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SettingsAppearanceFlowState&&(identical(other.aboutOpen, aboutOpen) || other.aboutOpen == aboutOpen));
}


@override
int get hashCode {
    return Object.hash(runtimeType,aboutOpen);
}

@override
String toString() {
    return 'SettingsAppearanceFlowState(aboutOpen: $aboutOpen)';
}


}

/// @nodoc
abstract mixin class _$SettingsAppearanceFlowStateCopyWith<$Res> implements $SettingsAppearanceFlowStateCopyWith<$Res> {
  factory _$SettingsAppearanceFlowStateCopyWith(_SettingsAppearanceFlowState value, $Res Function(_SettingsAppearanceFlowState) _then) = __$SettingsAppearanceFlowStateCopyWithImpl;
@override @useResult
$Res call({
 bool aboutOpen
});




}
/// @nodoc
class __$SettingsAppearanceFlowStateCopyWithImpl<$Res>
    implements _$SettingsAppearanceFlowStateCopyWith<$Res> {
  __$SettingsAppearanceFlowStateCopyWithImpl(this._self, this._then);

  final _SettingsAppearanceFlowState _self;
  final $Res Function(_SettingsAppearanceFlowState) _then;

/// Create a copy of SettingsAppearanceFlowState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? aboutOpen = null,}) {
  return _then(_SettingsAppearanceFlowState(
aboutOpen: null == aboutOpen ? _self.aboutOpen : aboutOpen // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
