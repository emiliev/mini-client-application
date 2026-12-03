// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'discovery_search_flow_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DiscoverySearchFlowState {

/// The query the flow opened with (`/search?q=spi`): the field starts
/// with it and it is searched at once. Null (the flow treats a blank
/// query as none) opens on the recent searches.
 String? get initialQuery;
/// Create a copy of DiscoverySearchFlowState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DiscoverySearchFlowStateCopyWith<DiscoverySearchFlowState> get copyWith => _$DiscoverySearchFlowStateCopyWithImpl<DiscoverySearchFlowState>(this as DiscoverySearchFlowState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DiscoverySearchFlowState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DiscoverySearchFlowState&&(identical(other.initialQuery, _this.initialQuery) || other.initialQuery == _this.initialQuery));
}


@override
int get hashCode {
  final _this = this as DiscoverySearchFlowState;
  return Object.hash(runtimeType,_this.initialQuery);
}

@override
String toString() {
  final _this = this as DiscoverySearchFlowState;
  return 'DiscoverySearchFlowState(initialQuery: ${_this.initialQuery})';
}


}

/// @nodoc
abstract mixin class $DiscoverySearchFlowStateCopyWith<$Res>  {
  factory $DiscoverySearchFlowStateCopyWith(DiscoverySearchFlowState value, $Res Function(DiscoverySearchFlowState) _then) = _$DiscoverySearchFlowStateCopyWithImpl;
@useResult
$Res call({
 String? initialQuery
});




}
/// @nodoc
class _$DiscoverySearchFlowStateCopyWithImpl<$Res>
    implements $DiscoverySearchFlowStateCopyWith<$Res> {
  _$DiscoverySearchFlowStateCopyWithImpl(this._self, this._then);

  final DiscoverySearchFlowState _self;
  final $Res Function(DiscoverySearchFlowState) _then;

/// Create a copy of DiscoverySearchFlowState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? initialQuery = freezed,}) {
  return _then(DiscoverySearchFlowState(
initialQuery: freezed == initialQuery ? _self.initialQuery : initialQuery // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [DiscoverySearchFlowState].
extension DiscoverySearchFlowStatePatterns on DiscoverySearchFlowState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DiscoverySearchFlowState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DiscoverySearchFlowState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DiscoverySearchFlowState value)  $default,){
final _that = this;
switch (_that) {
case _DiscoverySearchFlowState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DiscoverySearchFlowState value)?  $default,){
final _that = this;
switch (_that) {
case _DiscoverySearchFlowState() when $default != null:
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
case _DiscoverySearchFlowState() when $default != null:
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
case _DiscoverySearchFlowState():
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
case _DiscoverySearchFlowState() when $default != null:
return $default(_that.initialQuery);case _:
  return null;

}
}

}

/// @nodoc


class _DiscoverySearchFlowState implements DiscoverySearchFlowState {
  const _DiscoverySearchFlowState({this.initialQuery});
  

/// The query the flow opened with (`/search?q=spi`): the field starts
/// with it and it is searched at once. Null (the flow treats a blank
/// query as none) opens on the recent searches.
@override final  String? initialQuery;

/// Create a copy of DiscoverySearchFlowState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DiscoverySearchFlowStateCopyWith<_DiscoverySearchFlowState> get copyWith => __$DiscoverySearchFlowStateCopyWithImpl<_DiscoverySearchFlowState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DiscoverySearchFlowState&&(identical(other.initialQuery, initialQuery) || other.initialQuery == initialQuery));
}


@override
int get hashCode {
    return Object.hash(runtimeType,initialQuery);
}

@override
String toString() {
    return 'DiscoverySearchFlowState(initialQuery: $initialQuery)';
}


}

/// @nodoc
abstract mixin class _$DiscoverySearchFlowStateCopyWith<$Res> implements $DiscoverySearchFlowStateCopyWith<$Res> {
  factory _$DiscoverySearchFlowStateCopyWith(_DiscoverySearchFlowState value, $Res Function(_DiscoverySearchFlowState) _then) = __$DiscoverySearchFlowStateCopyWithImpl;
@override @useResult
$Res call({
 String? initialQuery
});




}
/// @nodoc
class __$DiscoverySearchFlowStateCopyWithImpl<$Res>
    implements _$DiscoverySearchFlowStateCopyWith<$Res> {
  __$DiscoverySearchFlowStateCopyWithImpl(this._self, this._then);

  final _DiscoverySearchFlowState _self;
  final $Res Function(_DiscoverySearchFlowState) _then;

/// Create a copy of DiscoverySearchFlowState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? initialQuery = freezed,}) {
  return _then(_DiscoverySearchFlowState(
initialQuery: freezed == initialQuery ? _self.initialQuery : initialQuery // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
