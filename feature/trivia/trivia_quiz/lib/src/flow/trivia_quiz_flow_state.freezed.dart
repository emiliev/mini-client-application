// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'trivia_quiz_flow_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TriviaQuizFlowState {

/// The flow was opened at a round (`/trivia/play?...`): it has no setup
/// page, so leaving the round leaves the flow (to the setup route below
/// it, T-0049's nested back stack).
 bool get linked;/// The round being played.
 RoundRequest? get round;/// The round that was just played.
 FinishedRound? get result;
/// Create a copy of TriviaQuizFlowState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TriviaQuizFlowStateCopyWith<TriviaQuizFlowState> get copyWith => _$TriviaQuizFlowStateCopyWithImpl<TriviaQuizFlowState>(this as TriviaQuizFlowState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as TriviaQuizFlowState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TriviaQuizFlowState&&(identical(other.linked, _this.linked) || other.linked == _this.linked)&&(identical(other.round, _this.round) || other.round == _this.round)&&(identical(other.result, _this.result) || other.result == _this.result));
}


@override
int get hashCode {
  final _this = this as TriviaQuizFlowState;
  return Object.hash(runtimeType,_this.linked,_this.round,_this.result);
}

@override
String toString() {
  final _this = this as TriviaQuizFlowState;
  return 'TriviaQuizFlowState(linked: ${_this.linked}, round: ${_this.round}, result: ${_this.result})';
}


}

/// @nodoc
abstract mixin class $TriviaQuizFlowStateCopyWith<$Res>  {
  factory $TriviaQuizFlowStateCopyWith(TriviaQuizFlowState value, $Res Function(TriviaQuizFlowState) _then) = _$TriviaQuizFlowStateCopyWithImpl;
@useResult
$Res call({
 bool linked, RoundRequest? round, FinishedRound? result
});


$RoundRequestCopyWith<$Res>? get round;$FinishedRoundCopyWith<$Res>? get result;

}
/// @nodoc
class _$TriviaQuizFlowStateCopyWithImpl<$Res>
    implements $TriviaQuizFlowStateCopyWith<$Res> {
  _$TriviaQuizFlowStateCopyWithImpl(this._self, this._then);

  final TriviaQuizFlowState _self;
  final $Res Function(TriviaQuizFlowState) _then;

/// Create a copy of TriviaQuizFlowState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? linked = null,Object? round = freezed,Object? result = freezed,}) {
  return _then(TriviaQuizFlowState(
linked: null == linked ? _self.linked : linked // ignore: cast_nullable_to_non_nullable
as bool,round: freezed == round ? _self.round : round // ignore: cast_nullable_to_non_nullable
as RoundRequest?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as FinishedRound?,
  ));
}
/// Create a copy of TriviaQuizFlowState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RoundRequestCopyWith<$Res>? get round {
    if (_self.round == null) {
    return null;
  }

  return $RoundRequestCopyWith<$Res>(_self.round!, (value) {
    return _then(_self.copyWith(round: value));
  });
}/// Create a copy of TriviaQuizFlowState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FinishedRoundCopyWith<$Res>? get result {
    if (_self.result == null) {
    return null;
  }

  return $FinishedRoundCopyWith<$Res>(_self.result!, (value) {
    return _then(_self.copyWith(result: value));
  });
}
}


/// Adds pattern-matching-related methods to [TriviaQuizFlowState].
extension TriviaQuizFlowStatePatterns on TriviaQuizFlowState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TriviaQuizFlowState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TriviaQuizFlowState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TriviaQuizFlowState value)  $default,){
final _that = this;
switch (_that) {
case _TriviaQuizFlowState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TriviaQuizFlowState value)?  $default,){
final _that = this;
switch (_that) {
case _TriviaQuizFlowState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool linked,  RoundRequest? round,  FinishedRound? result)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TriviaQuizFlowState() when $default != null:
return $default(_that.linked,_that.round,_that.result);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool linked,  RoundRequest? round,  FinishedRound? result)  $default,) {final _that = this;
switch (_that) {
case _TriviaQuizFlowState():
return $default(_that.linked,_that.round,_that.result);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool linked,  RoundRequest? round,  FinishedRound? result)?  $default,) {final _that = this;
switch (_that) {
case _TriviaQuizFlowState() when $default != null:
return $default(_that.linked,_that.round,_that.result);case _:
  return null;

}
}

}

/// @nodoc


class _TriviaQuizFlowState implements TriviaQuizFlowState {
  const _TriviaQuizFlowState({this.linked = false, this.round, this.result});
  

/// The flow was opened at a round (`/trivia/play?...`): it has no setup
/// page, so leaving the round leaves the flow (to the setup route below
/// it, T-0049's nested back stack).
@override@JsonKey() final  bool linked;
/// The round being played.
@override final  RoundRequest? round;
/// The round that was just played.
@override final  FinishedRound? result;

/// Create a copy of TriviaQuizFlowState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TriviaQuizFlowStateCopyWith<_TriviaQuizFlowState> get copyWith => __$TriviaQuizFlowStateCopyWithImpl<_TriviaQuizFlowState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TriviaQuizFlowState&&(identical(other.linked, linked) || other.linked == linked)&&(identical(other.round, round) || other.round == round)&&(identical(other.result, result) || other.result == result));
}


@override
int get hashCode {
    return Object.hash(runtimeType,linked,round,result);
}

@override
String toString() {
    return 'TriviaQuizFlowState(linked: $linked, round: $round, result: $result)';
}


}

/// @nodoc
abstract mixin class _$TriviaQuizFlowStateCopyWith<$Res> implements $TriviaQuizFlowStateCopyWith<$Res> {
  factory _$TriviaQuizFlowStateCopyWith(_TriviaQuizFlowState value, $Res Function(_TriviaQuizFlowState) _then) = __$TriviaQuizFlowStateCopyWithImpl;
@override @useResult
$Res call({
 bool linked, RoundRequest? round, FinishedRound? result
});


@override $RoundRequestCopyWith<$Res>? get round;@override $FinishedRoundCopyWith<$Res>? get result;

}
/// @nodoc
class __$TriviaQuizFlowStateCopyWithImpl<$Res>
    implements _$TriviaQuizFlowStateCopyWith<$Res> {
  __$TriviaQuizFlowStateCopyWithImpl(this._self, this._then);

  final _TriviaQuizFlowState _self;
  final $Res Function(_TriviaQuizFlowState) _then;

/// Create a copy of TriviaQuizFlowState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? linked = null,Object? round = freezed,Object? result = freezed,}) {
  return _then(_TriviaQuizFlowState(
linked: null == linked ? _self.linked : linked // ignore: cast_nullable_to_non_nullable
as bool,round: freezed == round ? _self.round : round // ignore: cast_nullable_to_non_nullable
as RoundRequest?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as FinishedRound?,
  ));
}

/// Create a copy of TriviaQuizFlowState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RoundRequestCopyWith<$Res>? get round {
    if (_self.round == null) {
    return null;
  }

  return $RoundRequestCopyWith<$Res>(_self.round!, (value) {
    return _then(_self.copyWith(round: value));
  });
}/// Create a copy of TriviaQuizFlowState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FinishedRoundCopyWith<$Res>? get result {
    if (_self.result == null) {
    return null;
  }

  return $FinishedRoundCopyWith<$Res>(_self.result!, (value) {
    return _then(_self.copyWith(result: value));
  });
}
}

/// @nodoc
mixin _$RoundRequest {

 String get category; String get difficulty; int? get seed;
/// Create a copy of RoundRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RoundRequestCopyWith<RoundRequest> get copyWith => _$RoundRequestCopyWithImpl<RoundRequest>(this as RoundRequest, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as RoundRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RoundRequest&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.difficulty, _this.difficulty) || other.difficulty == _this.difficulty)&&(identical(other.seed, _this.seed) || other.seed == _this.seed));
}


@override
int get hashCode {
  final _this = this as RoundRequest;
  return Object.hash(runtimeType,_this.category,_this.difficulty,_this.seed);
}

@override
String toString() {
  final _this = this as RoundRequest;
  return 'RoundRequest(category: ${_this.category}, difficulty: ${_this.difficulty}, seed: ${_this.seed})';
}


}

/// @nodoc
abstract mixin class $RoundRequestCopyWith<$Res>  {
  factory $RoundRequestCopyWith(RoundRequest value, $Res Function(RoundRequest) _then) = _$RoundRequestCopyWithImpl;
@useResult
$Res call({
 String category, String difficulty, int? seed
});




}
/// @nodoc
class _$RoundRequestCopyWithImpl<$Res>
    implements $RoundRequestCopyWith<$Res> {
  _$RoundRequestCopyWithImpl(this._self, this._then);

  final RoundRequest _self;
  final $Res Function(RoundRequest) _then;

/// Create a copy of RoundRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? category = null,Object? difficulty = null,Object? seed = freezed,}) {
  return _then(RoundRequest(
category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,difficulty: null == difficulty ? _self.difficulty : difficulty // ignore: cast_nullable_to_non_nullable
as String,seed: freezed == seed ? _self.seed : seed // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [RoundRequest].
extension RoundRequestPatterns on RoundRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RoundRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RoundRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RoundRequest value)  $default,){
final _that = this;
switch (_that) {
case _RoundRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RoundRequest value)?  $default,){
final _that = this;
switch (_that) {
case _RoundRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String category,  String difficulty,  int? seed)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RoundRequest() when $default != null:
return $default(_that.category,_that.difficulty,_that.seed);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String category,  String difficulty,  int? seed)  $default,) {final _that = this;
switch (_that) {
case _RoundRequest():
return $default(_that.category,_that.difficulty,_that.seed);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String category,  String difficulty,  int? seed)?  $default,) {final _that = this;
switch (_that) {
case _RoundRequest() when $default != null:
return $default(_that.category,_that.difficulty,_that.seed);case _:
  return null;

}
}

}

/// @nodoc


class _RoundRequest implements RoundRequest {
  const _RoundRequest({required this.category, required this.difficulty, this.seed});
  

@override final  String category;
@override final  String difficulty;
@override final  int? seed;

/// Create a copy of RoundRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RoundRequestCopyWith<_RoundRequest> get copyWith => __$RoundRequestCopyWithImpl<_RoundRequest>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RoundRequest&&(identical(other.category, category) || other.category == category)&&(identical(other.difficulty, difficulty) || other.difficulty == difficulty)&&(identical(other.seed, seed) || other.seed == seed));
}


@override
int get hashCode {
    return Object.hash(runtimeType,category,difficulty,seed);
}

@override
String toString() {
    return 'RoundRequest(category: $category, difficulty: $difficulty, seed: $seed)';
}


}

/// @nodoc
abstract mixin class _$RoundRequestCopyWith<$Res> implements $RoundRequestCopyWith<$Res> {
  factory _$RoundRequestCopyWith(_RoundRequest value, $Res Function(_RoundRequest) _then) = __$RoundRequestCopyWithImpl;
@override @useResult
$Res call({
 String category, String difficulty, int? seed
});




}
/// @nodoc
class __$RoundRequestCopyWithImpl<$Res>
    implements _$RoundRequestCopyWith<$Res> {
  __$RoundRequestCopyWithImpl(this._self, this._then);

  final _RoundRequest _self;
  final $Res Function(_RoundRequest) _then;

/// Create a copy of RoundRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? category = null,Object? difficulty = null,Object? seed = freezed,}) {
  return _then(_RoundRequest(
category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,difficulty: null == difficulty ? _self.difficulty : difficulty // ignore: cast_nullable_to_non_nullable
as String,seed: freezed == seed ? _self.seed : seed // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

/// @nodoc
mixin _$FinishedRound {

 TriviaRound get round; List<AnsweredQuestion> get answers; int get score; int get correct;
/// Create a copy of FinishedRound
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FinishedRoundCopyWith<FinishedRound> get copyWith => _$FinishedRoundCopyWithImpl<FinishedRound>(this as FinishedRound, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as FinishedRound;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FinishedRound&&(identical(other.round, _this.round) || other.round == _this.round)&&const DeepCollectionEquality().equals(other.answers, _this.answers)&&(identical(other.score, _this.score) || other.score == _this.score)&&(identical(other.correct, _this.correct) || other.correct == _this.correct));
}


@override
int get hashCode {
  final _this = this as FinishedRound;
  return Object.hash(runtimeType,_this.round,const DeepCollectionEquality().hash(_this.answers),_this.score,_this.correct);
}

@override
String toString() {
  final _this = this as FinishedRound;
  return 'FinishedRound(round: ${_this.round}, answers: ${_this.answers}, score: ${_this.score}, correct: ${_this.correct})';
}


}

/// @nodoc
abstract mixin class $FinishedRoundCopyWith<$Res>  {
  factory $FinishedRoundCopyWith(FinishedRound value, $Res Function(FinishedRound) _then) = _$FinishedRoundCopyWithImpl;
@useResult
$Res call({
 TriviaRound round, List<AnsweredQuestion> answers, int score, int correct
});


$TriviaRoundCopyWith<$Res> get round;

}
/// @nodoc
class _$FinishedRoundCopyWithImpl<$Res>
    implements $FinishedRoundCopyWith<$Res> {
  _$FinishedRoundCopyWithImpl(this._self, this._then);

  final FinishedRound _self;
  final $Res Function(FinishedRound) _then;

/// Create a copy of FinishedRound
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? round = null,Object? answers = null,Object? score = null,Object? correct = null,}) {
  return _then(FinishedRound(
round: null == round ? _self.round : round // ignore: cast_nullable_to_non_nullable
as TriviaRound,answers: null == answers ? _self.answers : answers // ignore: cast_nullable_to_non_nullable
as List<AnsweredQuestion>,score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as int,correct: null == correct ? _self.correct : correct // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of FinishedRound
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TriviaRoundCopyWith<$Res> get round {
  
  return $TriviaRoundCopyWith<$Res>(_self.round, (value) {
    return _then(_self.copyWith(round: value));
  });
}
}


/// Adds pattern-matching-related methods to [FinishedRound].
extension FinishedRoundPatterns on FinishedRound {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FinishedRound value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FinishedRound() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FinishedRound value)  $default,){
final _that = this;
switch (_that) {
case _FinishedRound():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FinishedRound value)?  $default,){
final _that = this;
switch (_that) {
case _FinishedRound() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( TriviaRound round,  List<AnsweredQuestion> answers,  int score,  int correct)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FinishedRound() when $default != null:
return $default(_that.round,_that.answers,_that.score,_that.correct);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( TriviaRound round,  List<AnsweredQuestion> answers,  int score,  int correct)  $default,) {final _that = this;
switch (_that) {
case _FinishedRound():
return $default(_that.round,_that.answers,_that.score,_that.correct);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( TriviaRound round,  List<AnsweredQuestion> answers,  int score,  int correct)?  $default,) {final _that = this;
switch (_that) {
case _FinishedRound() when $default != null:
return $default(_that.round,_that.answers,_that.score,_that.correct);case _:
  return null;

}
}

}

/// @nodoc


class _FinishedRound implements FinishedRound {
  const _FinishedRound({required this.round, required  List<AnsweredQuestion> answers, required this.score, required this.correct}): _answers = answers;
  

@override final  TriviaRound round;
 final  List<AnsweredQuestion> _answers;
@override List<AnsweredQuestion> get answers {
  if (_answers is EqualUnmodifiableListView) return _answers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_answers);
}

@override final  int score;
@override final  int correct;

/// Create a copy of FinishedRound
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FinishedRoundCopyWith<_FinishedRound> get copyWith => __$FinishedRoundCopyWithImpl<_FinishedRound>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FinishedRound&&(identical(other.round, round) || other.round == round)&&const DeepCollectionEquality().equals(other.answers, _answers)&&(identical(other.score, score) || other.score == score)&&(identical(other.correct, correct) || other.correct == correct));
}


@override
int get hashCode {
    return Object.hash(runtimeType,round,const DeepCollectionEquality().hash(_answers),score,correct);
}

@override
String toString() {
    return 'FinishedRound(round: $round, answers: $answers, score: $score, correct: $correct)';
}


}

/// @nodoc
abstract mixin class _$FinishedRoundCopyWith<$Res> implements $FinishedRoundCopyWith<$Res> {
  factory _$FinishedRoundCopyWith(_FinishedRound value, $Res Function(_FinishedRound) _then) = __$FinishedRoundCopyWithImpl;
@override @useResult
$Res call({
 TriviaRound round, List<AnsweredQuestion> answers, int score, int correct
});


@override $TriviaRoundCopyWith<$Res> get round;

}
/// @nodoc
class __$FinishedRoundCopyWithImpl<$Res>
    implements _$FinishedRoundCopyWith<$Res> {
  __$FinishedRoundCopyWithImpl(this._self, this._then);

  final _FinishedRound _self;
  final $Res Function(_FinishedRound) _then;

/// Create a copy of FinishedRound
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? round = null,Object? answers = null,Object? score = null,Object? correct = null,}) {
  return _then(_FinishedRound(
round: null == round ? _self.round : round // ignore: cast_nullable_to_non_nullable
as TriviaRound,answers: null == answers ? _self._answers : answers // ignore: cast_nullable_to_non_nullable
as List<AnsweredQuestion>,score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as int,correct: null == correct ? _self.correct : correct // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of FinishedRound
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TriviaRoundCopyWith<$Res> get round {
  
  return $TriviaRoundCopyWith<$Res>(_self.round, (value) {
    return _then(_self.copyWith(round: value));
  });
}
}

// dart format on
