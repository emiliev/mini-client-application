// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'creators_details_flow_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CreatorsDetailsFlowState {

/// The creator the flow opened on; the flow starts from the id alone (plan 01 §4.4).
 CreatorId get creatorId;
/// Create a copy of CreatorsDetailsFlowState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreatorsDetailsFlowStateCopyWith<CreatorsDetailsFlowState> get copyWith => _$CreatorsDetailsFlowStateCopyWithImpl<CreatorsDetailsFlowState>(this as CreatorsDetailsFlowState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CreatorsDetailsFlowState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreatorsDetailsFlowState&&(identical(other.creatorId, _this.creatorId) || other.creatorId == _this.creatorId));
}


@override
int get hashCode {
  final _this = this as CreatorsDetailsFlowState;
  return Object.hash(runtimeType,_this.creatorId);
}

@override
String toString() {
  final _this = this as CreatorsDetailsFlowState;
  return 'CreatorsDetailsFlowState(creatorId: ${_this.creatorId})';
}


}

/// @nodoc
abstract mixin class $CreatorsDetailsFlowStateCopyWith<$Res>  {
  factory $CreatorsDetailsFlowStateCopyWith(CreatorsDetailsFlowState value, $Res Function(CreatorsDetailsFlowState) _then) = _$CreatorsDetailsFlowStateCopyWithImpl;
@useResult
$Res call({
 CreatorId creatorId
});




}
/// @nodoc
class _$CreatorsDetailsFlowStateCopyWithImpl<$Res>
    implements $CreatorsDetailsFlowStateCopyWith<$Res> {
  _$CreatorsDetailsFlowStateCopyWithImpl(this._self, this._then);

  final CreatorsDetailsFlowState _self;
  final $Res Function(CreatorsDetailsFlowState) _then;

/// Create a copy of CreatorsDetailsFlowState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? creatorId = null,}) {
  return _then(CreatorsDetailsFlowState(
creatorId: null == creatorId ? _self.creatorId : creatorId // ignore: cast_nullable_to_non_nullable
as CreatorId,
  ));
}

}


/// Adds pattern-matching-related methods to [CreatorsDetailsFlowState].
extension CreatorsDetailsFlowStatePatterns on CreatorsDetailsFlowState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreatorsDetailsFlowState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreatorsDetailsFlowState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreatorsDetailsFlowState value)  $default,){
final _that = this;
switch (_that) {
case _CreatorsDetailsFlowState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreatorsDetailsFlowState value)?  $default,){
final _that = this;
switch (_that) {
case _CreatorsDetailsFlowState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CreatorId creatorId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreatorsDetailsFlowState() when $default != null:
return $default(_that.creatorId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CreatorId creatorId)  $default,) {final _that = this;
switch (_that) {
case _CreatorsDetailsFlowState():
return $default(_that.creatorId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CreatorId creatorId)?  $default,) {final _that = this;
switch (_that) {
case _CreatorsDetailsFlowState() when $default != null:
return $default(_that.creatorId);case _:
  return null;

}
}

}

/// @nodoc


class _CreatorsDetailsFlowState implements CreatorsDetailsFlowState {
  const _CreatorsDetailsFlowState({required this.creatorId});
  

/// The creator the flow opened on; the flow starts from the id alone (plan 01 §4.4).
@override final  CreatorId creatorId;

/// Create a copy of CreatorsDetailsFlowState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreatorsDetailsFlowStateCopyWith<_CreatorsDetailsFlowState> get copyWith => __$CreatorsDetailsFlowStateCopyWithImpl<_CreatorsDetailsFlowState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreatorsDetailsFlowState&&(identical(other.creatorId, creatorId) || other.creatorId == creatorId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,creatorId);
}

@override
String toString() {
    return 'CreatorsDetailsFlowState(creatorId: $creatorId)';
}


}

/// @nodoc
abstract mixin class _$CreatorsDetailsFlowStateCopyWith<$Res> implements $CreatorsDetailsFlowStateCopyWith<$Res> {
  factory _$CreatorsDetailsFlowStateCopyWith(_CreatorsDetailsFlowState value, $Res Function(_CreatorsDetailsFlowState) _then) = __$CreatorsDetailsFlowStateCopyWithImpl;
@override @useResult
$Res call({
 CreatorId creatorId
});




}
/// @nodoc
class __$CreatorsDetailsFlowStateCopyWithImpl<$Res>
    implements _$CreatorsDetailsFlowStateCopyWith<$Res> {
  __$CreatorsDetailsFlowStateCopyWithImpl(this._self, this._then);

  final _CreatorsDetailsFlowState _self;
  final $Res Function(_CreatorsDetailsFlowState) _then;

/// Create a copy of CreatorsDetailsFlowState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? creatorId = null,}) {
  return _then(_CreatorsDetailsFlowState(
creatorId: null == creatorId ? _self.creatorId : creatorId // ignore: cast_nullable_to_non_nullable
as CreatorId,
  ));
}


}

// dart format on
