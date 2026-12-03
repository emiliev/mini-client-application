// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'characters_search_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CharactersSearchState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CharactersSearchState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CharactersSearchState()';
}


}

/// @nodoc
class $CharactersSearchStateCopyWith<$Res>  {
$CharactersSearchStateCopyWith(CharactersSearchState _, $Res Function(CharactersSearchState) __);
}


/// Adds pattern-matching-related methods to [CharactersSearchState].
extension CharactersSearchStatePatterns on CharactersSearchState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Idle value)?  idle,TResult Function( _Searching value)?  searching,TResult Function( _Results value)?  results,TResult Function( _Empty value)?  empty,TResult Function( _Failure value)?  failure,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Idle() when idle != null:
return idle(_that);case _Searching() when searching != null:
return searching(_that);case _Results() when results != null:
return results(_that);case _Empty() when empty != null:
return empty(_that);case _Failure() when failure != null:
return failure(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Idle value)  idle,required TResult Function( _Searching value)  searching,required TResult Function( _Results value)  results,required TResult Function( _Empty value)  empty,required TResult Function( _Failure value)  failure,}){
final _that = this;
switch (_that) {
case _Idle():
return idle(_that);case _Searching():
return searching(_that);case _Results():
return results(_that);case _Empty():
return empty(_that);case _Failure():
return failure(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Idle value)?  idle,TResult? Function( _Searching value)?  searching,TResult? Function( _Results value)?  results,TResult? Function( _Empty value)?  empty,TResult? Function( _Failure value)?  failure,}){
final _that = this;
switch (_that) {
case _Idle() when idle != null:
return idle(_that);case _Searching() when searching != null:
return searching(_that);case _Results() when results != null:
return results(_that);case _Empty() when empty != null:
return empty(_that);case _Failure() when failure != null:
return failure(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( List<String> history,  bool clearFailed)?  idle,TResult Function( String query,  CharacterFacets facets)?  searching,TResult Function( String query,  PagedState<Character> page,  CharacterFacets facets)?  results,TResult Function( String query,  CharacterFacets facets)?  empty,TResult Function( String query,  CharacterFacets facets,  ApiFailure error,  StackTrace? stackTrace)?  failure,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Idle() when idle != null:
return idle(_that.history,_that.clearFailed);case _Searching() when searching != null:
return searching(_that.query,_that.facets);case _Results() when results != null:
return results(_that.query,_that.page,_that.facets);case _Empty() when empty != null:
return empty(_that.query,_that.facets);case _Failure() when failure != null:
return failure(_that.query,_that.facets,_that.error,_that.stackTrace);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( List<String> history,  bool clearFailed)  idle,required TResult Function( String query,  CharacterFacets facets)  searching,required TResult Function( String query,  PagedState<Character> page,  CharacterFacets facets)  results,required TResult Function( String query,  CharacterFacets facets)  empty,required TResult Function( String query,  CharacterFacets facets,  ApiFailure error,  StackTrace? stackTrace)  failure,}) {final _that = this;
switch (_that) {
case _Idle():
return idle(_that.history,_that.clearFailed);case _Searching():
return searching(_that.query,_that.facets);case _Results():
return results(_that.query,_that.page,_that.facets);case _Empty():
return empty(_that.query,_that.facets);case _Failure():
return failure(_that.query,_that.facets,_that.error,_that.stackTrace);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( List<String> history,  bool clearFailed)?  idle,TResult? Function( String query,  CharacterFacets facets)?  searching,TResult? Function( String query,  PagedState<Character> page,  CharacterFacets facets)?  results,TResult? Function( String query,  CharacterFacets facets)?  empty,TResult? Function( String query,  CharacterFacets facets,  ApiFailure error,  StackTrace? stackTrace)?  failure,}) {final _that = this;
switch (_that) {
case _Idle() when idle != null:
return idle(_that.history,_that.clearFailed);case _Searching() when searching != null:
return searching(_that.query,_that.facets);case _Results() when results != null:
return results(_that.query,_that.page,_that.facets);case _Empty() when empty != null:
return empty(_that.query,_that.facets);case _Failure() when failure != null:
return failure(_that.query,_that.facets,_that.error,_that.stackTrace);case _:
  return null;

}
}

}

/// @nodoc


class _Idle implements CharactersSearchState {
  const _Idle({required  List<String> history, this.clearFailed = false}): _history = history;
  

 final  List<String> _history;
 List<String> get history {
  if (_history is EqualUnmodifiableListView) return _history;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_history);
}

@JsonKey() final  bool clearFailed;

/// Create a copy of CharactersSearchState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$IdleCopyWith<_Idle> get copyWith => __$IdleCopyWithImpl<_Idle>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Idle&&const DeepCollectionEquality().equals(other.history, _history)&&(identical(other.clearFailed, clearFailed) || other.clearFailed == clearFailed));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_history),clearFailed);
}

@override
String toString() {
    return 'CharactersSearchState.idle(history: $history, clearFailed: $clearFailed)';
}


}

/// @nodoc
abstract mixin class _$IdleCopyWith<$Res> implements $CharactersSearchStateCopyWith<$Res> {
  factory _$IdleCopyWith(_Idle value, $Res Function(_Idle) _then) = __$IdleCopyWithImpl;
@useResult
$Res call({
 List<String> history, bool clearFailed
});




}
/// @nodoc
class __$IdleCopyWithImpl<$Res>
    implements _$IdleCopyWith<$Res> {
  __$IdleCopyWithImpl(this._self, this._then);

  final _Idle _self;
  final $Res Function(_Idle) _then;

/// Create a copy of CharactersSearchState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? history = null,Object? clearFailed = null,}) {
  return _then(_Idle(
history: null == history ? _self._history : history // ignore: cast_nullable_to_non_nullable
as List<String>,clearFailed: null == clearFailed ? _self.clearFailed : clearFailed // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class _Searching implements CharactersSearchState {
  const _Searching({required this.query, required this.facets});
  

 final  String query;
 final  CharacterFacets facets;

/// Create a copy of CharactersSearchState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SearchingCopyWith<_Searching> get copyWith => __$SearchingCopyWithImpl<_Searching>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Searching&&(identical(other.query, query) || other.query == query)&&(identical(other.facets, facets) || other.facets == facets));
}


@override
int get hashCode {
    return Object.hash(runtimeType,query,facets);
}

@override
String toString() {
    return 'CharactersSearchState.searching(query: $query, facets: $facets)';
}


}

/// @nodoc
abstract mixin class _$SearchingCopyWith<$Res> implements $CharactersSearchStateCopyWith<$Res> {
  factory _$SearchingCopyWith(_Searching value, $Res Function(_Searching) _then) = __$SearchingCopyWithImpl;
@useResult
$Res call({
 String query, CharacterFacets facets
});




}
/// @nodoc
class __$SearchingCopyWithImpl<$Res>
    implements _$SearchingCopyWith<$Res> {
  __$SearchingCopyWithImpl(this._self, this._then);

  final _Searching _self;
  final $Res Function(_Searching) _then;

/// Create a copy of CharactersSearchState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? query = null,Object? facets = null,}) {
  return _then(_Searching(
query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,facets: null == facets ? _self.facets : facets // ignore: cast_nullable_to_non_nullable
as CharacterFacets,
  ));
}


}

/// @nodoc


class _Results implements CharactersSearchState {
  const _Results({required this.query, required this.page, required this.facets});
  

 final  String query;
 final  PagedState<Character> page;
 final  CharacterFacets facets;

/// Create a copy of CharactersSearchState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ResultsCopyWith<_Results> get copyWith => __$ResultsCopyWithImpl<_Results>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Results&&(identical(other.query, query) || other.query == query)&&(identical(other.page, page) || other.page == page)&&(identical(other.facets, facets) || other.facets == facets));
}


@override
int get hashCode {
    return Object.hash(runtimeType,query,page,facets);
}

@override
String toString() {
    return 'CharactersSearchState.results(query: $query, page: $page, facets: $facets)';
}


}

/// @nodoc
abstract mixin class _$ResultsCopyWith<$Res> implements $CharactersSearchStateCopyWith<$Res> {
  factory _$ResultsCopyWith(_Results value, $Res Function(_Results) _then) = __$ResultsCopyWithImpl;
@useResult
$Res call({
 String query, PagedState<Character> page, CharacterFacets facets
});


$PagedStateCopyWith<Character, $Res> get page;

}
/// @nodoc
class __$ResultsCopyWithImpl<$Res>
    implements _$ResultsCopyWith<$Res> {
  __$ResultsCopyWithImpl(this._self, this._then);

  final _Results _self;
  final $Res Function(_Results) _then;

/// Create a copy of CharactersSearchState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? query = null,Object? page = null,Object? facets = null,}) {
  return _then(_Results(
query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as PagedState<Character>,facets: null == facets ? _self.facets : facets // ignore: cast_nullable_to_non_nullable
as CharacterFacets,
  ));
}

/// Create a copy of CharactersSearchState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PagedStateCopyWith<Character, $Res> get page {
  
  return $PagedStateCopyWith<Character, $Res>(_self.page, (value) {
    return _then(_self.copyWith(page: value));
  });
}
}

/// @nodoc


class _Empty implements CharactersSearchState {
  const _Empty({required this.query, required this.facets});
  

 final  String query;
 final  CharacterFacets facets;

/// Create a copy of CharactersSearchState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EmptyCopyWith<_Empty> get copyWith => __$EmptyCopyWithImpl<_Empty>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Empty&&(identical(other.query, query) || other.query == query)&&(identical(other.facets, facets) || other.facets == facets));
}


@override
int get hashCode {
    return Object.hash(runtimeType,query,facets);
}

@override
String toString() {
    return 'CharactersSearchState.empty(query: $query, facets: $facets)';
}


}

/// @nodoc
abstract mixin class _$EmptyCopyWith<$Res> implements $CharactersSearchStateCopyWith<$Res> {
  factory _$EmptyCopyWith(_Empty value, $Res Function(_Empty) _then) = __$EmptyCopyWithImpl;
@useResult
$Res call({
 String query, CharacterFacets facets
});




}
/// @nodoc
class __$EmptyCopyWithImpl<$Res>
    implements _$EmptyCopyWith<$Res> {
  __$EmptyCopyWithImpl(this._self, this._then);

  final _Empty _self;
  final $Res Function(_Empty) _then;

/// Create a copy of CharactersSearchState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? query = null,Object? facets = null,}) {
  return _then(_Empty(
query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,facets: null == facets ? _self.facets : facets // ignore: cast_nullable_to_non_nullable
as CharacterFacets,
  ));
}


}

/// @nodoc


class _Failure implements CharactersSearchState, McFailureState {
  const _Failure({required this.query, required this.facets, required this.error, this.stackTrace});
  

 final  String query;
 final  CharacterFacets facets;
 final  ApiFailure error;
 final  StackTrace? stackTrace;

/// Create a copy of CharactersSearchState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FailureCopyWith<_Failure> get copyWith => __$FailureCopyWithImpl<_Failure>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Failure&&(identical(other.query, query) || other.query == query)&&(identical(other.facets, facets) || other.facets == facets)&&(identical(other.error, error) || other.error == error)&&(identical(other.stackTrace, stackTrace) || other.stackTrace == stackTrace));
}


@override
int get hashCode {
    return Object.hash(runtimeType,query,facets,error,stackTrace);
}

@override
String toString() {
    return 'CharactersSearchState.failure(query: $query, facets: $facets, error: $error, stackTrace: $stackTrace)';
}


}

/// @nodoc
abstract mixin class _$FailureCopyWith<$Res> implements $CharactersSearchStateCopyWith<$Res> {
  factory _$FailureCopyWith(_Failure value, $Res Function(_Failure) _then) = __$FailureCopyWithImpl;
@useResult
$Res call({
 String query, CharacterFacets facets, ApiFailure error, StackTrace? stackTrace
});




}
/// @nodoc
class __$FailureCopyWithImpl<$Res>
    implements _$FailureCopyWith<$Res> {
  __$FailureCopyWithImpl(this._self, this._then);

  final _Failure _self;
  final $Res Function(_Failure) _then;

/// Create a copy of CharactersSearchState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? query = null,Object? facets = null,Object? error = null,Object? stackTrace = freezed,}) {
  return _then(_Failure(
query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,facets: null == facets ? _self.facets : facets // ignore: cast_nullable_to_non_nullable
as CharacterFacets,error: null == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as ApiFailure,stackTrace: freezed == stackTrace ? _self.stackTrace : stackTrace // ignore: cast_nullable_to_non_nullable
as StackTrace?,
  ));
}


}

// dart format on
