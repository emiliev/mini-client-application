// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'characters_search_flow_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CharactersSearchFlowState {

/// The query the flow opened with (`/characters/search?q=spi`): the field
/// starts with it and it is searched at once. Null (the flow treats a
/// blank query as none) opens on the recent searches.
 String? get initialQuery;
/// Create a copy of CharactersSearchFlowState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CharactersSearchFlowStateCopyWith<CharactersSearchFlowState> get copyWith => _$CharactersSearchFlowStateCopyWithImpl<CharactersSearchFlowState>(this as CharactersSearchFlowState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CharactersSearchFlowState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CharactersSearchFlowState&&(identical(other.initialQuery, _this.initialQuery) || other.initialQuery == _this.initialQuery));
}


@override
int get hashCode {
  final _this = this as CharactersSearchFlowState;
  return Object.hash(runtimeType,_this.initialQuery);
}

@override
String toString() {
  final _this = this as CharactersSearchFlowState;
  return 'CharactersSearchFlowState(initialQuery: ${_this.initialQuery})';
}


}

/// @nodoc
abstract mixin class $CharactersSearchFlowStateCopyWith<$Res>  {
  factory $CharactersSearchFlowStateCopyWith(CharactersSearchFlowState value, $Res Function(CharactersSearchFlowState) _then) = _$CharactersSearchFlowStateCopyWithImpl;
@useResult
$Res call({
 String? initialQuery
});




}
/// @nodoc
class _$CharactersSearchFlowStateCopyWithImpl<$Res>
    implements $CharactersSearchFlowStateCopyWith<$Res> {
  _$CharactersSearchFlowStateCopyWithImpl(this._self, this._then);

  final CharactersSearchFlowState _self;
  final $Res Function(CharactersSearchFlowState) _then;

/// Create a copy of CharactersSearchFlowState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? initialQuery = freezed,}) {
  return _then(CharactersSearchFlowState(
initialQuery: freezed == initialQuery ? _self.initialQuery : initialQuery // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CharactersSearchFlowState].
extension CharactersSearchFlowStatePatterns on CharactersSearchFlowState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CharactersSearchFlowState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CharactersSearchFlowState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CharactersSearchFlowState value)  $default,){
final _that = this;
switch (_that) {
case _CharactersSearchFlowState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CharactersSearchFlowState value)?  $default,){
final _that = this;
switch (_that) {
case _CharactersSearchFlowState() when $default != null:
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
case _CharactersSearchFlowState() when $default != null:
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
case _CharactersSearchFlowState():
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
case _CharactersSearchFlowState() when $default != null:
return $default(_that.initialQuery);case _:
  return null;

}
}

}

/// @nodoc


class _CharactersSearchFlowState implements CharactersSearchFlowState {
  const _CharactersSearchFlowState({this.initialQuery});
  

/// The query the flow opened with (`/characters/search?q=spi`): the field
/// starts with it and it is searched at once. Null (the flow treats a
/// blank query as none) opens on the recent searches.
@override final  String? initialQuery;

/// Create a copy of CharactersSearchFlowState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CharactersSearchFlowStateCopyWith<_CharactersSearchFlowState> get copyWith => __$CharactersSearchFlowStateCopyWithImpl<_CharactersSearchFlowState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CharactersSearchFlowState&&(identical(other.initialQuery, initialQuery) || other.initialQuery == initialQuery));
}


@override
int get hashCode {
    return Object.hash(runtimeType,initialQuery);
}

@override
String toString() {
    return 'CharactersSearchFlowState(initialQuery: $initialQuery)';
}


}

/// @nodoc
abstract mixin class _$CharactersSearchFlowStateCopyWith<$Res> implements $CharactersSearchFlowStateCopyWith<$Res> {
  factory _$CharactersSearchFlowStateCopyWith(_CharactersSearchFlowState value, $Res Function(_CharactersSearchFlowState) _then) = __$CharactersSearchFlowStateCopyWithImpl;
@override @useResult
$Res call({
 String? initialQuery
});




}
/// @nodoc
class __$CharactersSearchFlowStateCopyWithImpl<$Res>
    implements _$CharactersSearchFlowStateCopyWith<$Res> {
  __$CharactersSearchFlowStateCopyWithImpl(this._self, this._then);

  final _CharactersSearchFlowState _self;
  final $Res Function(_CharactersSearchFlowState) _then;

/// Create a copy of CharactersSearchFlowState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? initialQuery = freezed,}) {
  return _then(_CharactersSearchFlowState(
initialQuery: freezed == initialQuery ? _self.initialQuery : initialQuery // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
