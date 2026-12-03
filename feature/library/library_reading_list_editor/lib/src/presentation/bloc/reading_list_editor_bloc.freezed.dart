// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reading_list_editor_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ReadingListEditorState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ReadingListEditorState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ReadingListEditorState()';
}


}

/// @nodoc
class $ReadingListEditorStateCopyWith<$Res>  {
$ReadingListEditorStateCopyWith(ReadingListEditorState _, $Res Function(ReadingListEditorState) __);
}


/// Adds pattern-matching-related methods to [ReadingListEditorState].
extension ReadingListEditorStatePatterns on ReadingListEditorState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Loading value)?  loading,TResult Function( _SigningIn value)?  signingIn,TResult Function( _NotFound value)?  notFound,TResult Function( _LoadFailed value)?  loadFailed,TResult Function( _Editing value)?  editing,TResult Function( _SessionEnded value)?  sessionEnded,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Loading() when loading != null:
return loading(_that);case _SigningIn() when signingIn != null:
return signingIn(_that);case _NotFound() when notFound != null:
return notFound(_that);case _LoadFailed() when loadFailed != null:
return loadFailed(_that);case _Editing() when editing != null:
return editing(_that);case _SessionEnded() when sessionEnded != null:
return sessionEnded(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Loading value)  loading,required TResult Function( _SigningIn value)  signingIn,required TResult Function( _NotFound value)  notFound,required TResult Function( _LoadFailed value)  loadFailed,required TResult Function( _Editing value)  editing,required TResult Function( _SessionEnded value)  sessionEnded,}){
final _that = this;
switch (_that) {
case _Loading():
return loading(_that);case _SigningIn():
return signingIn(_that);case _NotFound():
return notFound(_that);case _LoadFailed():
return loadFailed(_that);case _Editing():
return editing(_that);case _SessionEnded():
return sessionEnded(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Loading value)?  loading,TResult? Function( _SigningIn value)?  signingIn,TResult? Function( _NotFound value)?  notFound,TResult? Function( _LoadFailed value)?  loadFailed,TResult? Function( _Editing value)?  editing,TResult? Function( _SessionEnded value)?  sessionEnded,}){
final _that = this;
switch (_that) {
case _Loading() when loading != null:
return loading(_that);case _SigningIn() when signingIn != null:
return signingIn(_that);case _NotFound() when notFound != null:
return notFound(_that);case _LoadFailed() when loadFailed != null:
return loadFailed(_that);case _Editing() when editing != null:
return editing(_that);case _SessionEnded() when sessionEnded != null:
return sessionEnded(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function()?  signingIn,TResult Function()?  notFound,TResult Function( ApiFailure error,  StackTrace? stackTrace)?  loadFailed,TResult Function( WizardState<ReadingListId> wizard,  bool existing)?  editing,TResult Function()?  sessionEnded,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Loading() when loading != null:
return loading();case _SigningIn() when signingIn != null:
return signingIn();case _NotFound() when notFound != null:
return notFound();case _LoadFailed() when loadFailed != null:
return loadFailed(_that.error,_that.stackTrace);case _Editing() when editing != null:
return editing(_that.wizard,_that.existing);case _SessionEnded() when sessionEnded != null:
return sessionEnded();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function()  signingIn,required TResult Function()  notFound,required TResult Function( ApiFailure error,  StackTrace? stackTrace)  loadFailed,required TResult Function( WizardState<ReadingListId> wizard,  bool existing)  editing,required TResult Function()  sessionEnded,}) {final _that = this;
switch (_that) {
case _Loading():
return loading();case _SigningIn():
return signingIn();case _NotFound():
return notFound();case _LoadFailed():
return loadFailed(_that.error,_that.stackTrace);case _Editing():
return editing(_that.wizard,_that.existing);case _SessionEnded():
return sessionEnded();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function()?  signingIn,TResult? Function()?  notFound,TResult? Function( ApiFailure error,  StackTrace? stackTrace)?  loadFailed,TResult? Function( WizardState<ReadingListId> wizard,  bool existing)?  editing,TResult? Function()?  sessionEnded,}) {final _that = this;
switch (_that) {
case _Loading() when loading != null:
return loading();case _SigningIn() when signingIn != null:
return signingIn();case _NotFound() when notFound != null:
return notFound();case _LoadFailed() when loadFailed != null:
return loadFailed(_that.error,_that.stackTrace);case _Editing() when editing != null:
return editing(_that.wizard,_that.existing);case _SessionEnded() when sessionEnded != null:
return sessionEnded();case _:
  return null;

}
}

}

/// @nodoc


class _Loading implements ReadingListEditorState {
  const _Loading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Loading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ReadingListEditorState.loading()';
}


}




/// @nodoc


class _SigningIn implements ReadingListEditorState {
  const _SigningIn();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SigningIn);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ReadingListEditorState.signingIn()';
}


}




/// @nodoc


class _NotFound implements ReadingListEditorState {
  const _NotFound();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NotFound);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ReadingListEditorState.notFound()';
}


}




/// @nodoc


class _LoadFailed implements ReadingListEditorState, McFailureState {
  const _LoadFailed(this.error, {this.stackTrace});
  

 final  ApiFailure error;
 final  StackTrace? stackTrace;

/// Create a copy of ReadingListEditorState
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
    return 'ReadingListEditorState.loadFailed(error: $error, stackTrace: $stackTrace)';
}


}

/// @nodoc
abstract mixin class _$LoadFailedCopyWith<$Res> implements $ReadingListEditorStateCopyWith<$Res> {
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

/// Create a copy of ReadingListEditorState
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


class _Editing implements ReadingListEditorState {
  const _Editing(this.wizard, {required this.existing});
  

 final  WizardState<ReadingListId> wizard;
 final  bool existing;

/// Create a copy of ReadingListEditorState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EditingCopyWith<_Editing> get copyWith => __$EditingCopyWithImpl<_Editing>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Editing&&(identical(other.wizard, wizard) || other.wizard == wizard)&&(identical(other.existing, existing) || other.existing == existing));
}


@override
int get hashCode {
    return Object.hash(runtimeType,wizard,existing);
}

@override
String toString() {
    return 'ReadingListEditorState.editing(wizard: $wizard, existing: $existing)';
}


}

/// @nodoc
abstract mixin class _$EditingCopyWith<$Res> implements $ReadingListEditorStateCopyWith<$Res> {
  factory _$EditingCopyWith(_Editing value, $Res Function(_Editing) _then) = __$EditingCopyWithImpl;
@useResult
$Res call({
 WizardState<ReadingListId> wizard, bool existing
});




}
/// @nodoc
class __$EditingCopyWithImpl<$Res>
    implements _$EditingCopyWith<$Res> {
  __$EditingCopyWithImpl(this._self, this._then);

  final _Editing _self;
  final $Res Function(_Editing) _then;

/// Create a copy of ReadingListEditorState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? wizard = null,Object? existing = null,}) {
  return _then(_Editing(
null == wizard ? _self.wizard : wizard // ignore: cast_nullable_to_non_nullable
as WizardState<ReadingListId>,existing: null == existing ? _self.existing : existing // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class _SessionEnded implements ReadingListEditorState {
  const _SessionEnded();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SessionEnded);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ReadingListEditorState.sessionEnded()';
}


}




// dart format on
