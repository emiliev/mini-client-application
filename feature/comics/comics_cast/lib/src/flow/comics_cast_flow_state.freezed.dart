// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'comics_cast_flow_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ComicsCastFlowState {

/// The issue the flow opened on; the flow starts from the id alone (plan 01 §4.4).
 IssueId get issueId;
/// Create a copy of ComicsCastFlowState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ComicsCastFlowStateCopyWith<ComicsCastFlowState> get copyWith => _$ComicsCastFlowStateCopyWithImpl<ComicsCastFlowState>(this as ComicsCastFlowState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ComicsCastFlowState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ComicsCastFlowState&&(identical(other.issueId, _this.issueId) || other.issueId == _this.issueId));
}


@override
int get hashCode {
  final _this = this as ComicsCastFlowState;
  return Object.hash(runtimeType,_this.issueId);
}

@override
String toString() {
  final _this = this as ComicsCastFlowState;
  return 'ComicsCastFlowState(issueId: ${_this.issueId})';
}


}

/// @nodoc
abstract mixin class $ComicsCastFlowStateCopyWith<$Res>  {
  factory $ComicsCastFlowStateCopyWith(ComicsCastFlowState value, $Res Function(ComicsCastFlowState) _then) = _$ComicsCastFlowStateCopyWithImpl;
@useResult
$Res call({
 IssueId issueId
});




}
/// @nodoc
class _$ComicsCastFlowStateCopyWithImpl<$Res>
    implements $ComicsCastFlowStateCopyWith<$Res> {
  _$ComicsCastFlowStateCopyWithImpl(this._self, this._then);

  final ComicsCastFlowState _self;
  final $Res Function(ComicsCastFlowState) _then;

/// Create a copy of ComicsCastFlowState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? issueId = null,}) {
  return _then(ComicsCastFlowState(
issueId: null == issueId ? _self.issueId : issueId // ignore: cast_nullable_to_non_nullable
as IssueId,
  ));
}

}


/// Adds pattern-matching-related methods to [ComicsCastFlowState].
extension ComicsCastFlowStatePatterns on ComicsCastFlowState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ComicsCastFlowState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ComicsCastFlowState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ComicsCastFlowState value)  $default,){
final _that = this;
switch (_that) {
case _ComicsCastFlowState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ComicsCastFlowState value)?  $default,){
final _that = this;
switch (_that) {
case _ComicsCastFlowState() when $default != null:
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
case _ComicsCastFlowState() when $default != null:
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
case _ComicsCastFlowState():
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
case _ComicsCastFlowState() when $default != null:
return $default(_that.issueId);case _:
  return null;

}
}

}

/// @nodoc


class _ComicsCastFlowState implements ComicsCastFlowState {
  const _ComicsCastFlowState({required this.issueId});
  

/// The issue the flow opened on; the flow starts from the id alone (plan 01 §4.4).
@override final  IssueId issueId;

/// Create a copy of ComicsCastFlowState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ComicsCastFlowStateCopyWith<_ComicsCastFlowState> get copyWith => __$ComicsCastFlowStateCopyWithImpl<_ComicsCastFlowState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ComicsCastFlowState&&(identical(other.issueId, issueId) || other.issueId == issueId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,issueId);
}

@override
String toString() {
    return 'ComicsCastFlowState(issueId: $issueId)';
}


}

/// @nodoc
abstract mixin class _$ComicsCastFlowStateCopyWith<$Res> implements $ComicsCastFlowStateCopyWith<$Res> {
  factory _$ComicsCastFlowStateCopyWith(_ComicsCastFlowState value, $Res Function(_ComicsCastFlowState) _then) = __$ComicsCastFlowStateCopyWithImpl;
@override @useResult
$Res call({
 IssueId issueId
});




}
/// @nodoc
class __$ComicsCastFlowStateCopyWithImpl<$Res>
    implements _$ComicsCastFlowStateCopyWith<$Res> {
  __$ComicsCastFlowStateCopyWithImpl(this._self, this._then);

  final _ComicsCastFlowState _self;
  final $Res Function(_ComicsCastFlowState) _then;

/// Create a copy of ComicsCastFlowState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? issueId = null,}) {
  return _then(_ComicsCastFlowState(
issueId: null == issueId ? _self.issueId : issueId // ignore: cast_nullable_to_non_nullable
as IssueId,
  ));
}


}

// dart format on
