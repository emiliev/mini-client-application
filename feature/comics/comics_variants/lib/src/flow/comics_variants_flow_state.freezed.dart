// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'comics_variants_flow_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ComicsVariantsFlowState {

/// The issue the flow opened on; the flow starts from the id alone (plan 01 §4.4).
 IssueId get issueId;
/// Create a copy of ComicsVariantsFlowState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ComicsVariantsFlowStateCopyWith<ComicsVariantsFlowState> get copyWith => _$ComicsVariantsFlowStateCopyWithImpl<ComicsVariantsFlowState>(this as ComicsVariantsFlowState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ComicsVariantsFlowState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ComicsVariantsFlowState&&(identical(other.issueId, _this.issueId) || other.issueId == _this.issueId));
}


@override
int get hashCode {
  final _this = this as ComicsVariantsFlowState;
  return Object.hash(runtimeType,_this.issueId);
}

@override
String toString() {
  final _this = this as ComicsVariantsFlowState;
  return 'ComicsVariantsFlowState(issueId: ${_this.issueId})';
}


}

/// @nodoc
abstract mixin class $ComicsVariantsFlowStateCopyWith<$Res>  {
  factory $ComicsVariantsFlowStateCopyWith(ComicsVariantsFlowState value, $Res Function(ComicsVariantsFlowState) _then) = _$ComicsVariantsFlowStateCopyWithImpl;
@useResult
$Res call({
 IssueId issueId
});




}
/// @nodoc
class _$ComicsVariantsFlowStateCopyWithImpl<$Res>
    implements $ComicsVariantsFlowStateCopyWith<$Res> {
  _$ComicsVariantsFlowStateCopyWithImpl(this._self, this._then);

  final ComicsVariantsFlowState _self;
  final $Res Function(ComicsVariantsFlowState) _then;

/// Create a copy of ComicsVariantsFlowState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? issueId = null,}) {
  return _then(ComicsVariantsFlowState(
issueId: null == issueId ? _self.issueId : issueId // ignore: cast_nullable_to_non_nullable
as IssueId,
  ));
}

}


/// Adds pattern-matching-related methods to [ComicsVariantsFlowState].
extension ComicsVariantsFlowStatePatterns on ComicsVariantsFlowState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ComicsVariantsFlowState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ComicsVariantsFlowState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ComicsVariantsFlowState value)  $default,){
final _that = this;
switch (_that) {
case _ComicsVariantsFlowState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ComicsVariantsFlowState value)?  $default,){
final _that = this;
switch (_that) {
case _ComicsVariantsFlowState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( IssueId issueId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ComicsVariantsFlowState() when $default != null:
return $default(_that.issueId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( IssueId issueId)  $default,) {final _that = this;
switch (_that) {
case _ComicsVariantsFlowState():
return $default(_that.issueId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( IssueId issueId)?  $default,) {final _that = this;
switch (_that) {
case _ComicsVariantsFlowState() when $default != null:
return $default(_that.issueId);case _:
  return null;

}
}

}

/// @nodoc


class _ComicsVariantsFlowState implements ComicsVariantsFlowState {
  const _ComicsVariantsFlowState({required this.issueId});
  

/// The issue the flow opened on; the flow starts from the id alone (plan 01 §4.4).
@override final  IssueId issueId;

/// Create a copy of ComicsVariantsFlowState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ComicsVariantsFlowStateCopyWith<_ComicsVariantsFlowState> get copyWith => __$ComicsVariantsFlowStateCopyWithImpl<_ComicsVariantsFlowState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ComicsVariantsFlowState&&(identical(other.issueId, issueId) || other.issueId == issueId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,issueId);
}

@override
String toString() {
    return 'ComicsVariantsFlowState(issueId: $issueId)';
}


}

/// @nodoc
abstract mixin class _$ComicsVariantsFlowStateCopyWith<$Res> implements $ComicsVariantsFlowStateCopyWith<$Res> {
  factory _$ComicsVariantsFlowStateCopyWith(_ComicsVariantsFlowState value, $Res Function(_ComicsVariantsFlowState) _then) = __$ComicsVariantsFlowStateCopyWithImpl;
@override @useResult
$Res call({
 IssueId issueId
});




}
/// @nodoc
class __$ComicsVariantsFlowStateCopyWithImpl<$Res>
    implements _$ComicsVariantsFlowStateCopyWith<$Res> {
  __$ComicsVariantsFlowStateCopyWithImpl(this._self, this._then);

  final _ComicsVariantsFlowState _self;
  final $Res Function(_ComicsVariantsFlowState) _then;

/// Create a copy of ComicsVariantsFlowState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? issueId = null,}) {
  return _then(_ComicsVariantsFlowState(
issueId: null == issueId ? _self.issueId : issueId // ignore: cast_nullable_to_non_nullable
as IssueId,
  ));
}


}

// dart format on
