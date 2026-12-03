// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'appearance_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AppearanceState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AppearanceState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AppearanceState()';
}


}




/// Adds pattern-matching-related methods to [AppearanceState].
extension AppearanceStatePatterns on AppearanceState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Loading value)?  loading,TResult Function( _Ready value)?  ready,TResult Function( _Failure value)?  failure,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Loading() when loading != null:
return loading(_that);case _Ready() when ready != null:
return ready(_that);case _Failure() when failure != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Loading value)  loading,required TResult Function( _Ready value)  ready,required TResult Function( _Failure value)  failure,}){
final _that = this;
switch (_that) {
case _Loading():
return loading(_that);case _Ready():
return ready(_that);case _Failure():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Loading value)?  loading,TResult? Function( _Ready value)?  ready,TResult? Function( _Failure value)?  failure,}){
final _that = this;
switch (_that) {
case _Loading() when loading != null:
return loading(_that);case _Ready() when ready != null:
return ready(_that);case _Failure() when failure != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( AppearancePreferences preferences,  AppearanceSyncStatus sync,  bool signingIn)?  ready,TResult Function( AppearancePreferences preferences,  StorageFailure error,  AppearanceSyncStatus sync,  bool signingIn,  StackTrace? stackTrace)?  failure,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Loading() when loading != null:
return loading();case _Ready() when ready != null:
return ready(_that.preferences,_that.sync,_that.signingIn);case _Failure() when failure != null:
return failure(_that.preferences,_that.error,_that.sync,_that.signingIn,_that.stackTrace);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( AppearancePreferences preferences,  AppearanceSyncStatus sync,  bool signingIn)  ready,required TResult Function( AppearancePreferences preferences,  StorageFailure error,  AppearanceSyncStatus sync,  bool signingIn,  StackTrace? stackTrace)  failure,}) {final _that = this;
switch (_that) {
case _Loading():
return loading();case _Ready():
return ready(_that.preferences,_that.sync,_that.signingIn);case _Failure():
return failure(_that.preferences,_that.error,_that.sync,_that.signingIn,_that.stackTrace);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( AppearancePreferences preferences,  AppearanceSyncStatus sync,  bool signingIn)?  ready,TResult? Function( AppearancePreferences preferences,  StorageFailure error,  AppearanceSyncStatus sync,  bool signingIn,  StackTrace? stackTrace)?  failure,}) {final _that = this;
switch (_that) {
case _Loading() when loading != null:
return loading();case _Ready() when ready != null:
return ready(_that.preferences,_that.sync,_that.signingIn);case _Failure() when failure != null:
return failure(_that.preferences,_that.error,_that.sync,_that.signingIn,_that.stackTrace);case _:
  return null;

}
}

}

/// @nodoc


class _Loading implements AppearanceState {
  const _Loading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Loading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AppearanceState.loading()';
}


}




/// @nodoc


class _Ready implements AppearanceState {
  const _Ready({required this.preferences, required this.sync, this.signingIn = false});
  

 final  AppearancePreferences preferences;
 final  AppearanceSyncStatus sync;
@JsonKey() final  bool signingIn;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Ready&&(identical(other.preferences, preferences) || other.preferences == preferences)&&(identical(other.sync, sync) || other.sync == sync)&&(identical(other.signingIn, signingIn) || other.signingIn == signingIn));
}


@override
int get hashCode {
    return Object.hash(runtimeType,preferences,sync,signingIn);
}

@override
String toString() {
    return 'AppearanceState.ready(preferences: $preferences, sync: $sync, signingIn: $signingIn)';
}


}




/// @nodoc


class _Failure implements AppearanceState, McFailureState {
  const _Failure(this.preferences, this.error, {required this.sync, this.signingIn = false, this.stackTrace});
  

 final  AppearancePreferences preferences;
 final  StorageFailure error;
 final  AppearanceSyncStatus sync;
@JsonKey() final  bool signingIn;
 final  StackTrace? stackTrace;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Failure&&(identical(other.preferences, preferences) || other.preferences == preferences)&&(identical(other.error, error) || other.error == error)&&(identical(other.sync, sync) || other.sync == sync)&&(identical(other.signingIn, signingIn) || other.signingIn == signingIn)&&(identical(other.stackTrace, stackTrace) || other.stackTrace == stackTrace));
}


@override
int get hashCode {
    return Object.hash(runtimeType,preferences,error,sync,signingIn,stackTrace);
}

@override
String toString() {
    return 'AppearanceState.failure(preferences: $preferences, error: $error, sync: $sync, signingIn: $signingIn, stackTrace: $stackTrace)';
}


}




// dart format on
