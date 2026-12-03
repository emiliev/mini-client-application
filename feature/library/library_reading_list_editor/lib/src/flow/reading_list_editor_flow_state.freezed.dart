// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reading_list_editor_flow_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ReadingListEditorFlowState {

/// The list being edited; null when a new list is created. The flow
/// starts from the id alone (plan 01 §4.4).
 ReadingListId? get editing;/// The deepest open step page (0 to 2). It mirrors the wizard's step:
/// the bloc writes it after each step change, and a pop of a step page
/// (back gesture, back button) is applied to the wizard.
 int get step;
/// Create a copy of ReadingListEditorFlowState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReadingListEditorFlowStateCopyWith<ReadingListEditorFlowState> get copyWith => _$ReadingListEditorFlowStateCopyWithImpl<ReadingListEditorFlowState>(this as ReadingListEditorFlowState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ReadingListEditorFlowState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReadingListEditorFlowState&&(identical(other.editing, _this.editing) || other.editing == _this.editing)&&(identical(other.step, _this.step) || other.step == _this.step));
}


@override
int get hashCode {
  final _this = this as ReadingListEditorFlowState;
  return Object.hash(runtimeType,_this.editing,_this.step);
}

@override
String toString() {
  final _this = this as ReadingListEditorFlowState;
  return 'ReadingListEditorFlowState(editing: ${_this.editing}, step: ${_this.step})';
}


}

/// @nodoc
abstract mixin class $ReadingListEditorFlowStateCopyWith<$Res>  {
  factory $ReadingListEditorFlowStateCopyWith(ReadingListEditorFlowState value, $Res Function(ReadingListEditorFlowState) _then) = _$ReadingListEditorFlowStateCopyWithImpl;
@useResult
$Res call({
 ReadingListId? editing, int step
});




}
/// @nodoc
class _$ReadingListEditorFlowStateCopyWithImpl<$Res>
    implements $ReadingListEditorFlowStateCopyWith<$Res> {
  _$ReadingListEditorFlowStateCopyWithImpl(this._self, this._then);

  final ReadingListEditorFlowState _self;
  final $Res Function(ReadingListEditorFlowState) _then;

/// Create a copy of ReadingListEditorFlowState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? editing = freezed,Object? step = null,}) {
  return _then(ReadingListEditorFlowState(
editing: freezed == editing ? _self.editing : editing // ignore: cast_nullable_to_non_nullable
as ReadingListId?,step: null == step ? _self.step : step // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ReadingListEditorFlowState].
extension ReadingListEditorFlowStatePatterns on ReadingListEditorFlowState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReadingListEditorFlowState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReadingListEditorFlowState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReadingListEditorFlowState value)  $default,){
final _that = this;
switch (_that) {
case _ReadingListEditorFlowState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReadingListEditorFlowState value)?  $default,){
final _that = this;
switch (_that) {
case _ReadingListEditorFlowState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ReadingListId? editing,  int step)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReadingListEditorFlowState() when $default != null:
return $default(_that.editing,_that.step);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ReadingListId? editing,  int step)  $default,) {final _that = this;
switch (_that) {
case _ReadingListEditorFlowState():
return $default(_that.editing,_that.step);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ReadingListId? editing,  int step)?  $default,) {final _that = this;
switch (_that) {
case _ReadingListEditorFlowState() when $default != null:
return $default(_that.editing,_that.step);case _:
  return null;

}
}

}

/// @nodoc


class _ReadingListEditorFlowState implements ReadingListEditorFlowState {
  const _ReadingListEditorFlowState({this.editing, this.step = 0});
  

/// The list being edited; null when a new list is created. The flow
/// starts from the id alone (plan 01 §4.4).
@override final  ReadingListId? editing;
/// The deepest open step page (0 to 2). It mirrors the wizard's step:
/// the bloc writes it after each step change, and a pop of a step page
/// (back gesture, back button) is applied to the wizard.
@override@JsonKey() final  int step;

/// Create a copy of ReadingListEditorFlowState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReadingListEditorFlowStateCopyWith<_ReadingListEditorFlowState> get copyWith => __$ReadingListEditorFlowStateCopyWithImpl<_ReadingListEditorFlowState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReadingListEditorFlowState&&(identical(other.editing, editing) || other.editing == editing)&&(identical(other.step, step) || other.step == step));
}


@override
int get hashCode {
    return Object.hash(runtimeType,editing,step);
}

@override
String toString() {
    return 'ReadingListEditorFlowState(editing: $editing, step: $step)';
}


}

/// @nodoc
abstract mixin class _$ReadingListEditorFlowStateCopyWith<$Res> implements $ReadingListEditorFlowStateCopyWith<$Res> {
  factory _$ReadingListEditorFlowStateCopyWith(_ReadingListEditorFlowState value, $Res Function(_ReadingListEditorFlowState) _then) = __$ReadingListEditorFlowStateCopyWithImpl;
@override @useResult
$Res call({
 ReadingListId? editing, int step
});




}
/// @nodoc
class __$ReadingListEditorFlowStateCopyWithImpl<$Res>
    implements _$ReadingListEditorFlowStateCopyWith<$Res> {
  __$ReadingListEditorFlowStateCopyWithImpl(this._self, this._then);

  final _ReadingListEditorFlowState _self;
  final $Res Function(_ReadingListEditorFlowState) _then;

/// Create a copy of ReadingListEditorFlowState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? editing = freezed,Object? step = null,}) {
  return _then(_ReadingListEditorFlowState(
editing: freezed == editing ? _self.editing : editing // ignore: cast_nullable_to_non_nullable
as ReadingListId?,step: null == step ? _self.step : step // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
