// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'series_search_flow_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SeriesSearchFlowState {

/// The query the flow opened with: the field starts with it and it is
/// searched at once. Null (the flow treats a blank query as none) opens on
/// the recent searches.
 String? get initialQuery;
/// Create a copy of SeriesSearchFlowState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SeriesSearchFlowStateCopyWith<SeriesSearchFlowState> get copyWith => _$SeriesSearchFlowStateCopyWithImpl<SeriesSearchFlowState>(this as SeriesSearchFlowState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SeriesSearchFlowState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SeriesSearchFlowState&&(identical(other.initialQuery, _this.initialQuery) || other.initialQuery == _this.initialQuery));
}


@override
int get hashCode {
  final _this = this as SeriesSearchFlowState;
  return Object.hash(runtimeType,_this.initialQuery);
}

@override
String toString() {
  final _this = this as SeriesSearchFlowState;
  return 'SeriesSearchFlowState(initialQuery: ${_this.initialQuery})';
}


}

/// @nodoc
abstract mixin class $SeriesSearchFlowStateCopyWith<$Res>  {
  factory $SeriesSearchFlowStateCopyWith(SeriesSearchFlowState value, $Res Function(SeriesSearchFlowState) _then) = _$SeriesSearchFlowStateCopyWithImpl;
@useResult
$Res call({
 String? initialQuery
});




}
/// @nodoc
class _$SeriesSearchFlowStateCopyWithImpl<$Res>
    implements $SeriesSearchFlowStateCopyWith<$Res> {
  _$SeriesSearchFlowStateCopyWithImpl(this._self, this._then);

  final SeriesSearchFlowState _self;
  final $Res Function(SeriesSearchFlowState) _then;

/// Create a copy of SeriesSearchFlowState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? initialQuery = freezed,}) {
  return _then(SeriesSearchFlowState(
initialQuery: freezed == initialQuery ? _self.initialQuery : initialQuery // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [SeriesSearchFlowState].
extension SeriesSearchFlowStatePatterns on SeriesSearchFlowState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SeriesSearchFlowState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SeriesSearchFlowState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SeriesSearchFlowState value)  $default,){
final _that = this;
switch (_that) {
case _SeriesSearchFlowState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SeriesSearchFlowState value)?  $default,){
final _that = this;
switch (_that) {
case _SeriesSearchFlowState() when $default != null:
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
case _SeriesSearchFlowState() when $default != null:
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
case _SeriesSearchFlowState():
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
case _SeriesSearchFlowState() when $default != null:
return $default(_that.initialQuery);case _:
  return null;

}
}

}

/// @nodoc


class _SeriesSearchFlowState implements SeriesSearchFlowState {
  const _SeriesSearchFlowState({this.initialQuery});
  

/// The query the flow opened with: the field starts with it and it is
/// searched at once. Null (the flow treats a blank query as none) opens on
/// the recent searches.
@override final  String? initialQuery;

/// Create a copy of SeriesSearchFlowState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SeriesSearchFlowStateCopyWith<_SeriesSearchFlowState> get copyWith => __$SeriesSearchFlowStateCopyWithImpl<_SeriesSearchFlowState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SeriesSearchFlowState&&(identical(other.initialQuery, initialQuery) || other.initialQuery == initialQuery));
}


@override
int get hashCode {
    return Object.hash(runtimeType,initialQuery);
}

@override
String toString() {
    return 'SeriesSearchFlowState(initialQuery: $initialQuery)';
}


}

/// @nodoc
abstract mixin class _$SeriesSearchFlowStateCopyWith<$Res> implements $SeriesSearchFlowStateCopyWith<$Res> {
  factory _$SeriesSearchFlowStateCopyWith(_SeriesSearchFlowState value, $Res Function(_SeriesSearchFlowState) _then) = __$SeriesSearchFlowStateCopyWithImpl;
@override @useResult
$Res call({
 String? initialQuery
});




}
/// @nodoc
class __$SeriesSearchFlowStateCopyWithImpl<$Res>
    implements _$SeriesSearchFlowStateCopyWith<$Res> {
  __$SeriesSearchFlowStateCopyWithImpl(this._self, this._then);

  final _SeriesSearchFlowState _self;
  final $Res Function(_SeriesSearchFlowState) _then;

/// Create a copy of SeriesSearchFlowState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? initialQuery = freezed,}) {
  return _then(_SeriesSearchFlowState(
initialQuery: freezed == initialQuery ? _self.initialQuery : initialQuery // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
