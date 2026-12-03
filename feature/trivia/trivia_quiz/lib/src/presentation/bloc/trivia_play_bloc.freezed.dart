// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'trivia_play_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TriviaPlayState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TriviaPlayState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'TriviaPlayState()';
}


}

/// @nodoc
class $TriviaPlayStateCopyWith<$Res>  {
$TriviaPlayStateCopyWith(TriviaPlayState _, $Res Function(TriviaPlayState) __);
}


/// Adds pattern-matching-related methods to [TriviaPlayState].
extension TriviaPlayStatePatterns on TriviaPlayState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Loading value)?  loading,TResult Function( _Failure value)?  failure,TResult Function( _Playing value)?  playing,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Loading() when loading != null:
return loading(_that);case _Failure() when failure != null:
return failure(_that);case _Playing() when playing != null:
return playing(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Loading value)  loading,required TResult Function( _Failure value)  failure,required TResult Function( _Playing value)  playing,}){
final _that = this;
switch (_that) {
case _Loading():
return loading(_that);case _Failure():
return failure(_that);case _Playing():
return playing(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Loading value)?  loading,TResult? Function( _Failure value)?  failure,TResult? Function( _Playing value)?  playing,}){
final _that = this;
switch (_that) {
case _Loading() when loading != null:
return loading(_that);case _Failure() when failure != null:
return failure(_that);case _Playing() when playing != null:
return playing(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( ApiFailure error,  StackTrace? stackTrace)?  failure,TResult Function( PlayView view)?  playing,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Loading() when loading != null:
return loading();case _Failure() when failure != null:
return failure(_that.error,_that.stackTrace);case _Playing() when playing != null:
return playing(_that.view);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( ApiFailure error,  StackTrace? stackTrace)  failure,required TResult Function( PlayView view)  playing,}) {final _that = this;
switch (_that) {
case _Loading():
return loading();case _Failure():
return failure(_that.error,_that.stackTrace);case _Playing():
return playing(_that.view);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( ApiFailure error,  StackTrace? stackTrace)?  failure,TResult? Function( PlayView view)?  playing,}) {final _that = this;
switch (_that) {
case _Loading() when loading != null:
return loading();case _Failure() when failure != null:
return failure(_that.error,_that.stackTrace);case _Playing() when playing != null:
return playing(_that.view);case _:
  return null;

}
}

}

/// @nodoc


class _Loading implements TriviaPlayState {
  const _Loading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Loading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'TriviaPlayState.loading()';
}


}




/// @nodoc


class _Failure implements TriviaPlayState, McFailureState {
  const _Failure(this.error, {this.stackTrace});
  

 final  ApiFailure error;
 final  StackTrace? stackTrace;

/// Create a copy of TriviaPlayState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FailureCopyWith<_Failure> get copyWith => __$FailureCopyWithImpl<_Failure>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Failure&&(identical(other.error, error) || other.error == error)&&(identical(other.stackTrace, stackTrace) || other.stackTrace == stackTrace));
}


@override
int get hashCode {
    return Object.hash(runtimeType,error,stackTrace);
}

@override
String toString() {
    return 'TriviaPlayState.failure(error: $error, stackTrace: $stackTrace)';
}


}

/// @nodoc
abstract mixin class _$FailureCopyWith<$Res> implements $TriviaPlayStateCopyWith<$Res> {
  factory _$FailureCopyWith(_Failure value, $Res Function(_Failure) _then) = __$FailureCopyWithImpl;
@useResult
$Res call({
 ApiFailure error, StackTrace? stackTrace
});




}
/// @nodoc
class __$FailureCopyWithImpl<$Res>
    implements _$FailureCopyWith<$Res> {
  __$FailureCopyWithImpl(this._self, this._then);

  final _Failure _self;
  final $Res Function(_Failure) _then;

/// Create a copy of TriviaPlayState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? error = null,Object? stackTrace = freezed,}) {
  return _then(_Failure(
null == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as ApiFailure,stackTrace: freezed == stackTrace ? _self.stackTrace : stackTrace // ignore: cast_nullable_to_non_nullable
as StackTrace?,
  ));
}


}

/// @nodoc


class _Playing implements TriviaPlayState {
  const _Playing(this.view);
  

 final  PlayView view;

/// Create a copy of TriviaPlayState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlayingCopyWith<_Playing> get copyWith => __$PlayingCopyWithImpl<_Playing>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Playing&&(identical(other.view, view) || other.view == view));
}


@override
int get hashCode {
    return Object.hash(runtimeType,view);
}

@override
String toString() {
    return 'TriviaPlayState.playing(view: $view)';
}


}

/// @nodoc
abstract mixin class _$PlayingCopyWith<$Res> implements $TriviaPlayStateCopyWith<$Res> {
  factory _$PlayingCopyWith(_Playing value, $Res Function(_Playing) _then) = __$PlayingCopyWithImpl;
@useResult
$Res call({
 PlayView view
});


$PlayViewCopyWith<$Res> get view;

}
/// @nodoc
class __$PlayingCopyWithImpl<$Res>
    implements _$PlayingCopyWith<$Res> {
  __$PlayingCopyWithImpl(this._self, this._then);

  final _Playing _self;
  final $Res Function(_Playing) _then;

/// Create a copy of TriviaPlayState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? view = null,}) {
  return _then(_Playing(
null == view ? _self.view : view // ignore: cast_nullable_to_non_nullable
as PlayView,
  ));
}

/// Create a copy of TriviaPlayState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlayViewCopyWith<$Res> get view {
  
  return $PlayViewCopyWith<$Res>(_self.view, (value) {
    return _then(_self.copyWith(view: value));
  });
}
}

/// @nodoc
mixin _$PlayView {

 TriviaQuestion get question;/// From 1.
 int get number; int get total;/// What is left on the countdown; frozen while paused and once revealed.
 int get remainingMs;/// The judged answer, once the question is revealed; null while asking.
 AnsweredQuestion? get answer; int get score; int get streak;/// The choices the 50/50 hint hid.
 Set<String> get hidden;/// Whether the hint can be used now.
 bool get hintOffered; bool get paused;/// The quit dialog should be open.
 bool get confirmingQuit; bool get isLast;
/// Create a copy of PlayView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlayViewCopyWith<PlayView> get copyWith => _$PlayViewCopyWithImpl<PlayView>(this as PlayView, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PlayView;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlayView&&(identical(other.question, _this.question) || other.question == _this.question)&&(identical(other.number, _this.number) || other.number == _this.number)&&(identical(other.total, _this.total) || other.total == _this.total)&&(identical(other.remainingMs, _this.remainingMs) || other.remainingMs == _this.remainingMs)&&(identical(other.answer, _this.answer) || other.answer == _this.answer)&&(identical(other.score, _this.score) || other.score == _this.score)&&(identical(other.streak, _this.streak) || other.streak == _this.streak)&&const DeepCollectionEquality().equals(other.hidden, _this.hidden)&&(identical(other.hintOffered, _this.hintOffered) || other.hintOffered == _this.hintOffered)&&(identical(other.paused, _this.paused) || other.paused == _this.paused)&&(identical(other.confirmingQuit, _this.confirmingQuit) || other.confirmingQuit == _this.confirmingQuit)&&(identical(other.isLast, _this.isLast) || other.isLast == _this.isLast));
}


@override
int get hashCode {
  final _this = this as PlayView;
  return Object.hash(runtimeType,_this.question,_this.number,_this.total,_this.remainingMs,_this.answer,_this.score,_this.streak,const DeepCollectionEquality().hash(_this.hidden),_this.hintOffered,_this.paused,_this.confirmingQuit,_this.isLast);
}

@override
String toString() {
  final _this = this as PlayView;
  return 'PlayView(question: ${_this.question}, number: ${_this.number}, total: ${_this.total}, remainingMs: ${_this.remainingMs}, answer: ${_this.answer}, score: ${_this.score}, streak: ${_this.streak}, hidden: ${_this.hidden}, hintOffered: ${_this.hintOffered}, paused: ${_this.paused}, confirmingQuit: ${_this.confirmingQuit}, isLast: ${_this.isLast})';
}


}

/// @nodoc
abstract mixin class $PlayViewCopyWith<$Res>  {
  factory $PlayViewCopyWith(PlayView value, $Res Function(PlayView) _then) = _$PlayViewCopyWithImpl;
@useResult
$Res call({
 TriviaQuestion question, int number, int total, int remainingMs, AnsweredQuestion? answer, int score, int streak, Set<String> hidden, bool hintOffered, bool paused, bool confirmingQuit, bool isLast
});


$TriviaQuestionCopyWith<$Res> get question;

}
/// @nodoc
class _$PlayViewCopyWithImpl<$Res>
    implements $PlayViewCopyWith<$Res> {
  _$PlayViewCopyWithImpl(this._self, this._then);

  final PlayView _self;
  final $Res Function(PlayView) _then;

/// Create a copy of PlayView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? question = null,Object? number = null,Object? total = null,Object? remainingMs = null,Object? answer = freezed,Object? score = null,Object? streak = null,Object? hidden = null,Object? hintOffered = null,Object? paused = null,Object? confirmingQuit = null,Object? isLast = null,}) {
  return _then(PlayView(
question: null == question ? _self.question : question // ignore: cast_nullable_to_non_nullable
as TriviaQuestion,number: null == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as int,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,remainingMs: null == remainingMs ? _self.remainingMs : remainingMs // ignore: cast_nullable_to_non_nullable
as int,answer: freezed == answer ? _self.answer : answer // ignore: cast_nullable_to_non_nullable
as AnsweredQuestion?,score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as int,streak: null == streak ? _self.streak : streak // ignore: cast_nullable_to_non_nullable
as int,hidden: null == hidden ? _self.hidden : hidden // ignore: cast_nullable_to_non_nullable
as Set<String>,hintOffered: null == hintOffered ? _self.hintOffered : hintOffered // ignore: cast_nullable_to_non_nullable
as bool,paused: null == paused ? _self.paused : paused // ignore: cast_nullable_to_non_nullable
as bool,confirmingQuit: null == confirmingQuit ? _self.confirmingQuit : confirmingQuit // ignore: cast_nullable_to_non_nullable
as bool,isLast: null == isLast ? _self.isLast : isLast // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of PlayView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TriviaQuestionCopyWith<$Res> get question {
  
  return $TriviaQuestionCopyWith<$Res>(_self.question, (value) {
    return _then(_self.copyWith(question: value));
  });
}
}


/// Adds pattern-matching-related methods to [PlayView].
extension PlayViewPatterns on PlayView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PlayView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PlayView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PlayView value)  $default,){
final _that = this;
switch (_that) {
case _PlayView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PlayView value)?  $default,){
final _that = this;
switch (_that) {
case _PlayView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( TriviaQuestion question,  int number,  int total,  int remainingMs,  AnsweredQuestion? answer,  int score,  int streak,  Set<String> hidden,  bool hintOffered,  bool paused,  bool confirmingQuit,  bool isLast)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PlayView() when $default != null:
return $default(_that.question,_that.number,_that.total,_that.remainingMs,_that.answer,_that.score,_that.streak,_that.hidden,_that.hintOffered,_that.paused,_that.confirmingQuit,_that.isLast);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( TriviaQuestion question,  int number,  int total,  int remainingMs,  AnsweredQuestion? answer,  int score,  int streak,  Set<String> hidden,  bool hintOffered,  bool paused,  bool confirmingQuit,  bool isLast)  $default,) {final _that = this;
switch (_that) {
case _PlayView():
return $default(_that.question,_that.number,_that.total,_that.remainingMs,_that.answer,_that.score,_that.streak,_that.hidden,_that.hintOffered,_that.paused,_that.confirmingQuit,_that.isLast);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( TriviaQuestion question,  int number,  int total,  int remainingMs,  AnsweredQuestion? answer,  int score,  int streak,  Set<String> hidden,  bool hintOffered,  bool paused,  bool confirmingQuit,  bool isLast)?  $default,) {final _that = this;
switch (_that) {
case _PlayView() when $default != null:
return $default(_that.question,_that.number,_that.total,_that.remainingMs,_that.answer,_that.score,_that.streak,_that.hidden,_that.hintOffered,_that.paused,_that.confirmingQuit,_that.isLast);case _:
  return null;

}
}

}

/// @nodoc


class _PlayView implements PlayView {
  const _PlayView({required this.question, required this.number, required this.total, required this.remainingMs, required this.answer, required this.score, required this.streak, required  Set<String> hidden, required this.hintOffered, required this.paused, required this.confirmingQuit, required this.isLast}): _hidden = hidden;
  

@override final  TriviaQuestion question;
/// From 1.
@override final  int number;
@override final  int total;
/// What is left on the countdown; frozen while paused and once revealed.
@override final  int remainingMs;
/// The judged answer, once the question is revealed; null while asking.
@override final  AnsweredQuestion? answer;
@override final  int score;
@override final  int streak;
/// The choices the 50/50 hint hid.
 final  Set<String> _hidden;
/// The choices the 50/50 hint hid.
@override Set<String> get hidden {
  if (_hidden is EqualUnmodifiableSetView) return _hidden;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_hidden);
}

/// Whether the hint can be used now.
@override final  bool hintOffered;
@override final  bool paused;
/// The quit dialog should be open.
@override final  bool confirmingQuit;
@override final  bool isLast;

/// Create a copy of PlayView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlayViewCopyWith<_PlayView> get copyWith => __$PlayViewCopyWithImpl<_PlayView>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PlayView&&(identical(other.question, question) || other.question == question)&&(identical(other.number, number) || other.number == number)&&(identical(other.total, total) || other.total == total)&&(identical(other.remainingMs, remainingMs) || other.remainingMs == remainingMs)&&(identical(other.answer, answer) || other.answer == answer)&&(identical(other.score, score) || other.score == score)&&(identical(other.streak, streak) || other.streak == streak)&&const DeepCollectionEquality().equals(other.hidden, _hidden)&&(identical(other.hintOffered, hintOffered) || other.hintOffered == hintOffered)&&(identical(other.paused, paused) || other.paused == paused)&&(identical(other.confirmingQuit, confirmingQuit) || other.confirmingQuit == confirmingQuit)&&(identical(other.isLast, isLast) || other.isLast == isLast));
}


@override
int get hashCode {
    return Object.hash(runtimeType,question,number,total,remainingMs,answer,score,streak,const DeepCollectionEquality().hash(_hidden),hintOffered,paused,confirmingQuit,isLast);
}

@override
String toString() {
    return 'PlayView(question: $question, number: $number, total: $total, remainingMs: $remainingMs, answer: $answer, score: $score, streak: $streak, hidden: $hidden, hintOffered: $hintOffered, paused: $paused, confirmingQuit: $confirmingQuit, isLast: $isLast)';
}


}

/// @nodoc
abstract mixin class _$PlayViewCopyWith<$Res> implements $PlayViewCopyWith<$Res> {
  factory _$PlayViewCopyWith(_PlayView value, $Res Function(_PlayView) _then) = __$PlayViewCopyWithImpl;
@override @useResult
$Res call({
 TriviaQuestion question, int number, int total, int remainingMs, AnsweredQuestion? answer, int score, int streak, Set<String> hidden, bool hintOffered, bool paused, bool confirmingQuit, bool isLast
});


@override $TriviaQuestionCopyWith<$Res> get question;

}
/// @nodoc
class __$PlayViewCopyWithImpl<$Res>
    implements _$PlayViewCopyWith<$Res> {
  __$PlayViewCopyWithImpl(this._self, this._then);

  final _PlayView _self;
  final $Res Function(_PlayView) _then;

/// Create a copy of PlayView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? question = null,Object? number = null,Object? total = null,Object? remainingMs = null,Object? answer = freezed,Object? score = null,Object? streak = null,Object? hidden = null,Object? hintOffered = null,Object? paused = null,Object? confirmingQuit = null,Object? isLast = null,}) {
  return _then(_PlayView(
question: null == question ? _self.question : question // ignore: cast_nullable_to_non_nullable
as TriviaQuestion,number: null == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as int,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,remainingMs: null == remainingMs ? _self.remainingMs : remainingMs // ignore: cast_nullable_to_non_nullable
as int,answer: freezed == answer ? _self.answer : answer // ignore: cast_nullable_to_non_nullable
as AnsweredQuestion?,score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as int,streak: null == streak ? _self.streak : streak // ignore: cast_nullable_to_non_nullable
as int,hidden: null == hidden ? _self._hidden : hidden // ignore: cast_nullable_to_non_nullable
as Set<String>,hintOffered: null == hintOffered ? _self.hintOffered : hintOffered // ignore: cast_nullable_to_non_nullable
as bool,paused: null == paused ? _self.paused : paused // ignore: cast_nullable_to_non_nullable
as bool,confirmingQuit: null == confirmingQuit ? _self.confirmingQuit : confirmingQuit // ignore: cast_nullable_to_non_nullable
as bool,isLast: null == isLast ? _self.isLast : isLast // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of PlayView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TriviaQuestionCopyWith<$Res> get question {
  
  return $TriviaQuestionCopyWith<$Res>(_self.question, (value) {
    return _then(_self.copyWith(question: value));
  });
}
}

// dart format on
