// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'discovery_search_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DiscoverySearchState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DiscoverySearchState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'DiscoverySearchState()';
}


}

/// @nodoc
class $DiscoverySearchStateCopyWith<$Res>  {
$DiscoverySearchStateCopyWith(DiscoverySearchState _, $Res Function(DiscoverySearchState) __);
}


/// Adds pattern-matching-related methods to [DiscoverySearchState].
extension DiscoverySearchStatePatterns on DiscoverySearchState {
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( List<String> history,  bool clearFailed)?  idle,TResult Function( String query)?  searching,TResult Function( String query,  SearchResults results,  SearchFilter filter)?  results,TResult Function( String query)?  empty,TResult Function( String query,  ApiFailure error,  StackTrace? stackTrace)?  failure,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Idle() when idle != null:
return idle(_that.history,_that.clearFailed);case _Searching() when searching != null:
return searching(_that.query);case _Results() when results != null:
return results(_that.query,_that.results,_that.filter);case _Empty() when empty != null:
return empty(_that.query);case _Failure() when failure != null:
return failure(_that.query,_that.error,_that.stackTrace);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( List<String> history,  bool clearFailed)  idle,required TResult Function( String query)  searching,required TResult Function( String query,  SearchResults results,  SearchFilter filter)  results,required TResult Function( String query)  empty,required TResult Function( String query,  ApiFailure error,  StackTrace? stackTrace)  failure,}) {final _that = this;
switch (_that) {
case _Idle():
return idle(_that.history,_that.clearFailed);case _Searching():
return searching(_that.query);case _Results():
return results(_that.query,_that.results,_that.filter);case _Empty():
return empty(_that.query);case _Failure():
return failure(_that.query,_that.error,_that.stackTrace);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( List<String> history,  bool clearFailed)?  idle,TResult? Function( String query)?  searching,TResult? Function( String query,  SearchResults results,  SearchFilter filter)?  results,TResult? Function( String query)?  empty,TResult? Function( String query,  ApiFailure error,  StackTrace? stackTrace)?  failure,}) {final _that = this;
switch (_that) {
case _Idle() when idle != null:
return idle(_that.history,_that.clearFailed);case _Searching() when searching != null:
return searching(_that.query);case _Results() when results != null:
return results(_that.query,_that.results,_that.filter);case _Empty() when empty != null:
return empty(_that.query);case _Failure() when failure != null:
return failure(_that.query,_that.error,_that.stackTrace);case _:
  return null;

}
}

}

/// @nodoc


class _Idle implements DiscoverySearchState {
  const _Idle({required  List<String> history, this.clearFailed = false}): _history = history;
  

 final  List<String> _history;
 List<String> get history {
  if (_history is EqualUnmodifiableListView) return _history;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_history);
}

@JsonKey() final  bool clearFailed;

/// Create a copy of DiscoverySearchState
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
    return 'DiscoverySearchState.idle(history: $history, clearFailed: $clearFailed)';
}


}

/// @nodoc
abstract mixin class _$IdleCopyWith<$Res> implements $DiscoverySearchStateCopyWith<$Res> {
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

/// Create a copy of DiscoverySearchState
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


class _Searching implements DiscoverySearchState {
  const _Searching({required this.query});
  

 final  String query;

/// Create a copy of DiscoverySearchState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SearchingCopyWith<_Searching> get copyWith => __$SearchingCopyWithImpl<_Searching>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Searching&&(identical(other.query, query) || other.query == query));
}


@override
int get hashCode {
    return Object.hash(runtimeType,query);
}

@override
String toString() {
    return 'DiscoverySearchState.searching(query: $query)';
}


}

/// @nodoc
abstract mixin class _$SearchingCopyWith<$Res> implements $DiscoverySearchStateCopyWith<$Res> {
  factory _$SearchingCopyWith(_Searching value, $Res Function(_Searching) _then) = __$SearchingCopyWithImpl;
@useResult
$Res call({
 String query
});




}
/// @nodoc
class __$SearchingCopyWithImpl<$Res>
    implements _$SearchingCopyWith<$Res> {
  __$SearchingCopyWithImpl(this._self, this._then);

  final _Searching _self;
  final $Res Function(_Searching) _then;

/// Create a copy of DiscoverySearchState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? query = null,}) {
  return _then(_Searching(
query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _Results implements DiscoverySearchState {
  const _Results({required this.query, required this.results, required this.filter});
  

 final  String query;
 final  SearchResults results;
 final  SearchFilter filter;

/// Create a copy of DiscoverySearchState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ResultsCopyWith<_Results> get copyWith => __$ResultsCopyWithImpl<_Results>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Results&&(identical(other.query, query) || other.query == query)&&(identical(other.results, results) || other.results == results)&&(identical(other.filter, filter) || other.filter == filter));
}


@override
int get hashCode {
    return Object.hash(runtimeType,query,results,filter);
}

@override
String toString() {
    return 'DiscoverySearchState.results(query: $query, results: $results, filter: $filter)';
}


}

/// @nodoc
abstract mixin class _$ResultsCopyWith<$Res> implements $DiscoverySearchStateCopyWith<$Res> {
  factory _$ResultsCopyWith(_Results value, $Res Function(_Results) _then) = __$ResultsCopyWithImpl;
@useResult
$Res call({
 String query, SearchResults results, SearchFilter filter
});


$SearchResultsCopyWith<$Res> get results;

}
/// @nodoc
class __$ResultsCopyWithImpl<$Res>
    implements _$ResultsCopyWith<$Res> {
  __$ResultsCopyWithImpl(this._self, this._then);

  final _Results _self;
  final $Res Function(_Results) _then;

/// Create a copy of DiscoverySearchState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? query = null,Object? results = null,Object? filter = null,}) {
  return _then(_Results(
query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,results: null == results ? _self.results : results // ignore: cast_nullable_to_non_nullable
as SearchResults,filter: null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as SearchFilter,
  ));
}

/// Create a copy of DiscoverySearchState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SearchResultsCopyWith<$Res> get results {
  
  return $SearchResultsCopyWith<$Res>(_self.results, (value) {
    return _then(_self.copyWith(results: value));
  });
}
}

/// @nodoc


class _Empty implements DiscoverySearchState {
  const _Empty({required this.query});
  

 final  String query;

/// Create a copy of DiscoverySearchState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EmptyCopyWith<_Empty> get copyWith => __$EmptyCopyWithImpl<_Empty>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Empty&&(identical(other.query, query) || other.query == query));
}


@override
int get hashCode {
    return Object.hash(runtimeType,query);
}

@override
String toString() {
    return 'DiscoverySearchState.empty(query: $query)';
}


}

/// @nodoc
abstract mixin class _$EmptyCopyWith<$Res> implements $DiscoverySearchStateCopyWith<$Res> {
  factory _$EmptyCopyWith(_Empty value, $Res Function(_Empty) _then) = __$EmptyCopyWithImpl;
@useResult
$Res call({
 String query
});




}
/// @nodoc
class __$EmptyCopyWithImpl<$Res>
    implements _$EmptyCopyWith<$Res> {
  __$EmptyCopyWithImpl(this._self, this._then);

  final _Empty _self;
  final $Res Function(_Empty) _then;

/// Create a copy of DiscoverySearchState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? query = null,}) {
  return _then(_Empty(
query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _Failure implements DiscoverySearchState, McFailureState {
  const _Failure({required this.query, required this.error, this.stackTrace});
  

 final  String query;
 final  ApiFailure error;
 final  StackTrace? stackTrace;

/// Create a copy of DiscoverySearchState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FailureCopyWith<_Failure> get copyWith => __$FailureCopyWithImpl<_Failure>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Failure&&(identical(other.query, query) || other.query == query)&&(identical(other.error, error) || other.error == error)&&(identical(other.stackTrace, stackTrace) || other.stackTrace == stackTrace));
}


@override
int get hashCode {
    return Object.hash(runtimeType,query,error,stackTrace);
}

@override
String toString() {
    return 'DiscoverySearchState.failure(query: $query, error: $error, stackTrace: $stackTrace)';
}


}

/// @nodoc
abstract mixin class _$FailureCopyWith<$Res> implements $DiscoverySearchStateCopyWith<$Res> {
  factory _$FailureCopyWith(_Failure value, $Res Function(_Failure) _then) = __$FailureCopyWithImpl;
@useResult
$Res call({
 String query, ApiFailure error, StackTrace? stackTrace
});




}
/// @nodoc
class __$FailureCopyWithImpl<$Res>
    implements _$FailureCopyWith<$Res> {
  __$FailureCopyWithImpl(this._self, this._then);

  final _Failure _self;
  final $Res Function(_Failure) _then;

/// Create a copy of DiscoverySearchState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? query = null,Object? error = null,Object? stackTrace = freezed,}) {
  return _then(_Failure(
query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,error: null == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as ApiFailure,stackTrace: freezed == stackTrace ? _self.stackTrace : stackTrace // ignore: cast_nullable_to_non_nullable
as StackTrace?,
  ));
}


}

// dart format on
