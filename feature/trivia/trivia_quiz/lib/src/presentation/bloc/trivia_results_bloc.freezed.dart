// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'trivia_results_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TriviaResultsState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TriviaResultsState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'TriviaResultsState()';
}


}

/// @nodoc
class $TriviaResultsStateCopyWith<$Res>  {
$TriviaResultsStateCopyWith(TriviaResultsState _, $Res Function(TriviaResultsState) __);
}


/// Adds pattern-matching-related methods to [TriviaResultsState].
extension TriviaResultsStatePatterns on TriviaResultsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Saving value)?  saving,TResult Function( _Saved value)?  saved,TResult Function( _NotSaved value)?  notSaved,TResult Function( _SignedOut value)?  signedOut,TResult Function( _SigningIn value)?  signingIn,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Saving() when saving != null:
return saving(_that);case _Saved() when saved != null:
return saved(_that);case _NotSaved() when notSaved != null:
return notSaved(_that);case _SignedOut() when signedOut != null:
return signedOut(_that);case _SigningIn() when signingIn != null:
return signingIn(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Saving value)  saving,required TResult Function( _Saved value)  saved,required TResult Function( _NotSaved value)  notSaved,required TResult Function( _SignedOut value)  signedOut,required TResult Function( _SigningIn value)  signingIn,}){
final _that = this;
switch (_that) {
case _Saving():
return saving(_that);case _Saved():
return saved(_that);case _NotSaved():
return notSaved(_that);case _SignedOut():
return signedOut(_that);case _SigningIn():
return signingIn(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Saving value)?  saving,TResult? Function( _Saved value)?  saved,TResult? Function( _NotSaved value)?  notSaved,TResult? Function( _SignedOut value)?  signedOut,TResult? Function( _SigningIn value)?  signingIn,}){
final _that = this;
switch (_that) {
case _Saving() when saving != null:
return saving(_that);case _Saved() when saved != null:
return saved(_that);case _NotSaved() when notSaved != null:
return notSaved(_that);case _SignedOut() when signedOut != null:
return signedOut(_that);case _SigningIn() when signingIn != null:
return signingIn(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  saving,TResult Function( ServerResult result)?  saved,TResult Function( ApiFailure error,  StackTrace? stackTrace)?  notSaved,TResult Function()?  signedOut,TResult Function()?  signingIn,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Saving() when saving != null:
return saving();case _Saved() when saved != null:
return saved(_that.result);case _NotSaved() when notSaved != null:
return notSaved(_that.error,_that.stackTrace);case _SignedOut() when signedOut != null:
return signedOut();case _SigningIn() when signingIn != null:
return signingIn();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  saving,required TResult Function( ServerResult result)  saved,required TResult Function( ApiFailure error,  StackTrace? stackTrace)  notSaved,required TResult Function()  signedOut,required TResult Function()  signingIn,}) {final _that = this;
switch (_that) {
case _Saving():
return saving();case _Saved():
return saved(_that.result);case _NotSaved():
return notSaved(_that.error,_that.stackTrace);case _SignedOut():
return signedOut();case _SigningIn():
return signingIn();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  saving,TResult? Function( ServerResult result)?  saved,TResult? Function( ApiFailure error,  StackTrace? stackTrace)?  notSaved,TResult? Function()?  signedOut,TResult? Function()?  signingIn,}) {final _that = this;
switch (_that) {
case _Saving() when saving != null:
return saving();case _Saved() when saved != null:
return saved(_that.result);case _NotSaved() when notSaved != null:
return notSaved(_that.error,_that.stackTrace);case _SignedOut() when signedOut != null:
return signedOut();case _SigningIn() when signingIn != null:
return signingIn();case _:
  return null;

}
}

}

/// @nodoc


class _Saving implements TriviaResultsState {
  const _Saving();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Saving);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'TriviaResultsState.saving()';
}


}




/// @nodoc


class _Saved implements TriviaResultsState {
  const _Saved(this.result);
  

 final  ServerResult result;

/// Create a copy of TriviaResultsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SavedCopyWith<_Saved> get copyWith => __$SavedCopyWithImpl<_Saved>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Saved&&(identical(other.result, result) || other.result == result));
}


@override
int get hashCode {
    return Object.hash(runtimeType,result);
}

@override
String toString() {
    return 'TriviaResultsState.saved(result: $result)';
}


}

/// @nodoc
abstract mixin class _$SavedCopyWith<$Res> implements $TriviaResultsStateCopyWith<$Res> {
  factory _$SavedCopyWith(_Saved value, $Res Function(_Saved) _then) = __$SavedCopyWithImpl;
@useResult
$Res call({
 ServerResult result
});


$ServerResultCopyWith<$Res> get result;

}
/// @nodoc
class __$SavedCopyWithImpl<$Res>
    implements _$SavedCopyWith<$Res> {
  __$SavedCopyWithImpl(this._self, this._then);

  final _Saved _self;
  final $Res Function(_Saved) _then;

/// Create a copy of TriviaResultsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? result = null,}) {
  return _then(_Saved(
null == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as ServerResult,
  ));
}

/// Create a copy of TriviaResultsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ServerResultCopyWith<$Res> get result {
  
  return $ServerResultCopyWith<$Res>(_self.result, (value) {
    return _then(_self.copyWith(result: value));
  });
}
}

/// @nodoc


class _NotSaved implements TriviaResultsState, McFailureState {
  const _NotSaved(this.error, {this.stackTrace});
  

 final  ApiFailure error;
 final  StackTrace? stackTrace;

/// Create a copy of TriviaResultsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NotSavedCopyWith<_NotSaved> get copyWith => __$NotSavedCopyWithImpl<_NotSaved>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NotSaved&&(identical(other.error, error) || other.error == error)&&(identical(other.stackTrace, stackTrace) || other.stackTrace == stackTrace));
}


@override
int get hashCode {
    return Object.hash(runtimeType,error,stackTrace);
}

@override
String toString() {
    return 'TriviaResultsState.notSaved(error: $error, stackTrace: $stackTrace)';
}


}

/// @nodoc
abstract mixin class _$NotSavedCopyWith<$Res> implements $TriviaResultsStateCopyWith<$Res> {
  factory _$NotSavedCopyWith(_NotSaved value, $Res Function(_NotSaved) _then) = __$NotSavedCopyWithImpl;
@useResult
$Res call({
 ApiFailure error, StackTrace? stackTrace
});




}
/// @nodoc
class __$NotSavedCopyWithImpl<$Res>
    implements _$NotSavedCopyWith<$Res> {
  __$NotSavedCopyWithImpl(this._self, this._then);

  final _NotSaved _self;
  final $Res Function(_NotSaved) _then;

/// Create a copy of TriviaResultsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? error = null,Object? stackTrace = freezed,}) {
  return _then(_NotSaved(
null == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as ApiFailure,stackTrace: freezed == stackTrace ? _self.stackTrace : stackTrace // ignore: cast_nullable_to_non_nullable
as StackTrace?,
  ));
}


}

/// @nodoc


class _SignedOut implements TriviaResultsState {
  const _SignedOut();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SignedOut);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'TriviaResultsState.signedOut()';
}


}




/// @nodoc


class _SigningIn implements TriviaResultsState {
  const _SigningIn();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SigningIn);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'TriviaResultsState.signingIn()';
}


}




// dart format on
