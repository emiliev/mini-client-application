// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stories_search_flow_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$StoriesSearchFlowState {

/// The query the flow opened with: the field starts with it and it is
/// searched at once. Null (the flow treats a blank query as none) opens on
/// the recent searches.
 String? get initialQuery;
/// Create a copy of StoriesSearchFlowState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StoriesSearchFlowStateCopyWith<StoriesSearchFlowState> get copyWith => _$StoriesSearchFlowStateCopyWithImpl<StoriesSearchFlowState>(this as StoriesSearchFlowState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as StoriesSearchFlowState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StoriesSearchFlowState&&(identical(other.initialQuery, _this.initialQuery) || other.initialQuery == _this.initialQuery));
}


@override
int get hashCode {
  final _this = this as StoriesSearchFlowState;
  return Object.hash(runtimeType,_this.initialQuery);
}

@override
String toString() {
  final _this = this as StoriesSearchFlowState;
  return 'StoriesSearchFlowState(initialQuery: ${_this.initialQuery})';
}


}

/// @nodoc
abstract mixin class $StoriesSearchFlowStateCopyWith<$Res>  {
  factory $StoriesSearchFlowStateCopyWith(StoriesSearchFlowState value, $Res Function(StoriesSearchFlowState) _then) = _$StoriesSearchFlowStateCopyWithImpl;
@useResult
$Res call({
 String? initialQuery
});




}
/// @nodoc
class _$StoriesSearchFlowStateCopyWithImpl<$Res>
    implements $StoriesSearchFlowStateCopyWith<$Res> {
  _$StoriesSearchFlowStateCopyWithImpl(this._self, this._then);

  final StoriesSearchFlowState _self;
  final $Res Function(StoriesSearchFlowState) _then;

/// Create a copy of StoriesSearchFlowState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? initialQuery = freezed,}) {
  return _then(StoriesSearchFlowState(
initialQuery: freezed == initialQuery ? _self.initialQuery : initialQuery // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [StoriesSearchFlowState].
extension StoriesSearchFlowStatePatterns on StoriesSearchFlowState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StoriesSearchFlowState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StoriesSearchFlowState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StoriesSearchFlowState value)  $default,){
final _that = this;
switch (_that) {
case _StoriesSearchFlowState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StoriesSearchFlowState value)?  $default,){
final _that = this;
switch (_that) {
case _StoriesSearchFlowState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? initialQuery)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StoriesSearchFlowState() when $default != null:
return $default(_that.initialQuery);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? initialQuery)  $default,) {final _that = this;
switch (_that) {
case _StoriesSearchFlowState():
return $default(_that.initialQuery);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? initialQuery)?  $default,) {final _that = this;
switch (_that) {
case _StoriesSearchFlowState() when $default != null:
return $default(_that.initialQuery);case _:
  return null;

}
}

}

/// @nodoc


class _StoriesSearchFlowState implements StoriesSearchFlowState {
  const _StoriesSearchFlowState({this.initialQuery});
  

/// The query the flow opened with: the field starts with it and it is
/// searched at once. Null (the flow treats a blank query as none) opens on
/// the recent searches.
@override final  String? initialQuery;

/// Create a copy of StoriesSearchFlowState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StoriesSearchFlowStateCopyWith<_StoriesSearchFlowState> get copyWith => __$StoriesSearchFlowStateCopyWithImpl<_StoriesSearchFlowState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StoriesSearchFlowState&&(identical(other.initialQuery, initialQuery) || other.initialQuery == initialQuery));
}


@override
int get hashCode {
    return Object.hash(runtimeType,initialQuery);
}

@override
String toString() {
    return 'StoriesSearchFlowState(initialQuery: $initialQuery)';
}


}

/// @nodoc
abstract mixin class _$StoriesSearchFlowStateCopyWith<$Res> implements $StoriesSearchFlowStateCopyWith<$Res> {
  factory _$StoriesSearchFlowStateCopyWith(_StoriesSearchFlowState value, $Res Function(_StoriesSearchFlowState) _then) = __$StoriesSearchFlowStateCopyWithImpl;
@override @useResult
$Res call({
 String? initialQuery
});




}
/// @nodoc
class __$StoriesSearchFlowStateCopyWithImpl<$Res>
    implements _$StoriesSearchFlowStateCopyWith<$Res> {
  __$StoriesSearchFlowStateCopyWithImpl(this._self, this._then);

  final _StoriesSearchFlowState _self;
  final $Res Function(_StoriesSearchFlowState) _then;

/// Create a copy of StoriesSearchFlowState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? initialQuery = freezed,}) {
  return _then(_StoriesSearchFlowState(
initialQuery: freezed == initialQuery ? _self.initialQuery : initialQuery // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
