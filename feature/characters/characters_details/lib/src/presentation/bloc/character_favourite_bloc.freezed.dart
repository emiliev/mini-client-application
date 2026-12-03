// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'character_favourite_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CharacterFavouriteState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CharacterFavouriteState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CharacterFavouriteState()';
}


}

/// @nodoc
class $CharacterFavouriteStateCopyWith<$Res>  {
$CharacterFavouriteStateCopyWith(CharacterFavouriteState _, $Res Function(CharacterFavouriteState) __);
}


/// Adds pattern-matching-related methods to [CharacterFavouriteState].
extension CharacterFavouriteStatePatterns on CharacterFavouriteState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Loading value)?  loading,TResult Function( _SigningIn value)?  signingIn,TResult Function( _Ready value)?  ready,TResult Function( _LoadFailed value)?  loadFailed,TResult Function( _SaveFailed value)?  saveFailed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Loading() when loading != null:
return loading(_that);case _SigningIn() when signingIn != null:
return signingIn(_that);case _Ready() when ready != null:
return ready(_that);case _LoadFailed() when loadFailed != null:
return loadFailed(_that);case _SaveFailed() when saveFailed != null:
return saveFailed(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Loading value)  loading,required TResult Function( _SigningIn value)  signingIn,required TResult Function( _Ready value)  ready,required TResult Function( _LoadFailed value)  loadFailed,required TResult Function( _SaveFailed value)  saveFailed,}){
final _that = this;
switch (_that) {
case _Loading():
return loading(_that);case _SigningIn():
return signingIn(_that);case _Ready():
return ready(_that);case _LoadFailed():
return loadFailed(_that);case _SaveFailed():
return saveFailed(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Loading value)?  loading,TResult? Function( _SigningIn value)?  signingIn,TResult? Function( _Ready value)?  ready,TResult? Function( _LoadFailed value)?  loadFailed,TResult? Function( _SaveFailed value)?  saveFailed,}){
final _that = this;
switch (_that) {
case _Loading() when loading != null:
return loading(_that);case _SigningIn() when signingIn != null:
return signingIn(_that);case _Ready() when ready != null:
return ready(_that);case _LoadFailed() when loadFailed != null:
return loadFailed(_that);case _SaveFailed() when saveFailed != null:
return saveFailed(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function()?  signingIn,TResult Function( bool favourite,  bool saving)?  ready,TResult Function( ApiFailure error,  StackTrace? stackTrace)?  loadFailed,TResult Function( ApiFailure error,  bool favourite,  StackTrace? stackTrace)?  saveFailed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Loading() when loading != null:
return loading();case _SigningIn() when signingIn != null:
return signingIn();case _Ready() when ready != null:
return ready(_that.favourite,_that.saving);case _LoadFailed() when loadFailed != null:
return loadFailed(_that.error,_that.stackTrace);case _SaveFailed() when saveFailed != null:
return saveFailed(_that.error,_that.favourite,_that.stackTrace);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function()  signingIn,required TResult Function( bool favourite,  bool saving)  ready,required TResult Function( ApiFailure error,  StackTrace? stackTrace)  loadFailed,required TResult Function( ApiFailure error,  bool favourite,  StackTrace? stackTrace)  saveFailed,}) {final _that = this;
switch (_that) {
case _Loading():
return loading();case _SigningIn():
return signingIn();case _Ready():
return ready(_that.favourite,_that.saving);case _LoadFailed():
return loadFailed(_that.error,_that.stackTrace);case _SaveFailed():
return saveFailed(_that.error,_that.favourite,_that.stackTrace);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function()?  signingIn,TResult? Function( bool favourite,  bool saving)?  ready,TResult? Function( ApiFailure error,  StackTrace? stackTrace)?  loadFailed,TResult? Function( ApiFailure error,  bool favourite,  StackTrace? stackTrace)?  saveFailed,}) {final _that = this;
switch (_that) {
case _Loading() when loading != null:
return loading();case _SigningIn() when signingIn != null:
return signingIn();case _Ready() when ready != null:
return ready(_that.favourite,_that.saving);case _LoadFailed() when loadFailed != null:
return loadFailed(_that.error,_that.stackTrace);case _SaveFailed() when saveFailed != null:
return saveFailed(_that.error,_that.favourite,_that.stackTrace);case _:
  return null;

}
}

}

/// @nodoc


class _Loading implements CharacterFavouriteState {
  const _Loading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Loading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CharacterFavouriteState.loading()';
}


}




/// @nodoc


class _SigningIn implements CharacterFavouriteState {
  const _SigningIn();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SigningIn);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CharacterFavouriteState.signingIn()';
}


}




/// @nodoc


class _Ready implements CharacterFavouriteState {
  const _Ready({required this.favourite, this.saving = false});
  

 final  bool favourite;
@JsonKey() final  bool saving;

/// Create a copy of CharacterFavouriteState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReadyCopyWith<_Ready> get copyWith => __$ReadyCopyWithImpl<_Ready>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Ready&&(identical(other.favourite, favourite) || other.favourite == favourite)&&(identical(other.saving, saving) || other.saving == saving));
}


@override
int get hashCode {
    return Object.hash(runtimeType,favourite,saving);
}

@override
String toString() {
    return 'CharacterFavouriteState.ready(favourite: $favourite, saving: $saving)';
}


}

/// @nodoc
abstract mixin class _$ReadyCopyWith<$Res> implements $CharacterFavouriteStateCopyWith<$Res> {
  factory _$ReadyCopyWith(_Ready value, $Res Function(_Ready) _then) = __$ReadyCopyWithImpl;
@useResult
$Res call({
 bool favourite, bool saving
});




}
/// @nodoc
class __$ReadyCopyWithImpl<$Res>
    implements _$ReadyCopyWith<$Res> {
  __$ReadyCopyWithImpl(this._self, this._then);

  final _Ready _self;
  final $Res Function(_Ready) _then;

/// Create a copy of CharacterFavouriteState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? favourite = null,Object? saving = null,}) {
  return _then(_Ready(
favourite: null == favourite ? _self.favourite : favourite // ignore: cast_nullable_to_non_nullable
as bool,saving: null == saving ? _self.saving : saving // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class _LoadFailed implements CharacterFavouriteState, McFailureState {
  const _LoadFailed(this.error, {this.stackTrace});
  

 final  ApiFailure error;
 final  StackTrace? stackTrace;

/// Create a copy of CharacterFavouriteState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoadFailedCopyWith<_LoadFailed> get copyWith => __$LoadFailedCopyWithImpl<_LoadFailed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoadFailed&&(identical(other.error, error) || other.error == error)&&(identical(other.stackTrace, stackTrace) || other.stackTrace == stackTrace));
}


@override
int get hashCode {
    return Object.hash(runtimeType,error,stackTrace);
}

@override
String toString() {
    return 'CharacterFavouriteState.loadFailed(error: $error, stackTrace: $stackTrace)';
}


}

/// @nodoc
abstract mixin class _$LoadFailedCopyWith<$Res> implements $CharacterFavouriteStateCopyWith<$Res> {
  factory _$LoadFailedCopyWith(_LoadFailed value, $Res Function(_LoadFailed) _then) = __$LoadFailedCopyWithImpl;
@useResult
$Res call({
 ApiFailure error, StackTrace? stackTrace
});




}
/// @nodoc
class __$LoadFailedCopyWithImpl<$Res>
    implements _$LoadFailedCopyWith<$Res> {
  __$LoadFailedCopyWithImpl(this._self, this._then);

  final _LoadFailed _self;
  final $Res Function(_LoadFailed) _then;

/// Create a copy of CharacterFavouriteState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? error = null,Object? stackTrace = freezed,}) {
  return _then(_LoadFailed(
null == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as ApiFailure,stackTrace: freezed == stackTrace ? _self.stackTrace : stackTrace // ignore: cast_nullable_to_non_nullable
as StackTrace?,
  ));
}


}

/// @nodoc


class _SaveFailed implements CharacterFavouriteState, McFailureState {
  const _SaveFailed(this.error, {required this.favourite, this.stackTrace});
  

 final  ApiFailure error;
 final  bool favourite;
 final  StackTrace? stackTrace;

/// Create a copy of CharacterFavouriteState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SaveFailedCopyWith<_SaveFailed> get copyWith => __$SaveFailedCopyWithImpl<_SaveFailed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SaveFailed&&(identical(other.error, error) || other.error == error)&&(identical(other.favourite, favourite) || other.favourite == favourite)&&(identical(other.stackTrace, stackTrace) || other.stackTrace == stackTrace));
}


@override
int get hashCode {
    return Object.hash(runtimeType,error,favourite,stackTrace);
}

@override
String toString() {
    return 'CharacterFavouriteState.saveFailed(error: $error, favourite: $favourite, stackTrace: $stackTrace)';
}


}

/// @nodoc
abstract mixin class _$SaveFailedCopyWith<$Res> implements $CharacterFavouriteStateCopyWith<$Res> {
  factory _$SaveFailedCopyWith(_SaveFailed value, $Res Function(_SaveFailed) _then) = __$SaveFailedCopyWithImpl;
@useResult
$Res call({
 ApiFailure error, bool favourite, StackTrace? stackTrace
});




}
/// @nodoc
class __$SaveFailedCopyWithImpl<$Res>
    implements _$SaveFailedCopyWith<$Res> {
  __$SaveFailedCopyWithImpl(this._self, this._then);

  final _SaveFailed _self;
  final $Res Function(_SaveFailed) _then;

/// Create a copy of CharacterFavouriteState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? error = null,Object? favourite = null,Object? stackTrace = freezed,}) {
  return _then(_SaveFailed(
null == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as ApiFailure,favourite: null == favourite ? _self.favourite : favourite // ignore: cast_nullable_to_non_nullable
as bool,stackTrace: freezed == stackTrace ? _self.stackTrace : stackTrace // ignore: cast_nullable_to_non_nullable
as StackTrace?,
  ));
}


}

// dart format on
