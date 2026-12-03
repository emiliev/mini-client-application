// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'trivia.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TriviaCategory {

 String get id; String get name; int get questionCount; ApiImage get image;
/// Create a copy of TriviaCategory
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TriviaCategoryCopyWith<TriviaCategory> get copyWith => _$TriviaCategoryCopyWithImpl<TriviaCategory>(this as TriviaCategory, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as TriviaCategory;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TriviaCategory&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.questionCount, _this.questionCount) || other.questionCount == _this.questionCount)&&(identical(other.image, _this.image) || other.image == _this.image));
}


@override
int get hashCode {
  final _this = this as TriviaCategory;
  return Object.hash(runtimeType,_this.id,_this.name,_this.questionCount,_this.image);
}

@override
String toString() {
  final _this = this as TriviaCategory;
  return 'TriviaCategory(id: ${_this.id}, name: ${_this.name}, questionCount: ${_this.questionCount}, image: ${_this.image})';
}


}

/// @nodoc
abstract mixin class $TriviaCategoryCopyWith<$Res>  {
  factory $TriviaCategoryCopyWith(TriviaCategory value, $Res Function(TriviaCategory) _then) = _$TriviaCategoryCopyWithImpl;
@useResult
$Res call({
 String id, String name, int questionCount, ApiImage image
});




}
/// @nodoc
class _$TriviaCategoryCopyWithImpl<$Res>
    implements $TriviaCategoryCopyWith<$Res> {
  _$TriviaCategoryCopyWithImpl(this._self, this._then);

  final TriviaCategory _self;
  final $Res Function(TriviaCategory) _then;

/// Create a copy of TriviaCategory
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? questionCount = null,Object? image = null,}) {
  return _then(TriviaCategory(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,questionCount: null == questionCount ? _self.questionCount : questionCount // ignore: cast_nullable_to_non_nullable
as int,image: null == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as ApiImage,
  ));
}

}


/// Adds pattern-matching-related methods to [TriviaCategory].
extension TriviaCategoryPatterns on TriviaCategory {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TriviaCategory value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TriviaCategory() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TriviaCategory value)  $default,){
final _that = this;
switch (_that) {
case _TriviaCategory():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TriviaCategory value)?  $default,){
final _that = this;
switch (_that) {
case _TriviaCategory() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  int questionCount,  ApiImage image)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TriviaCategory() when $default != null:
return $default(_that.id,_that.name,_that.questionCount,_that.image);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  int questionCount,  ApiImage image)  $default,) {final _that = this;
switch (_that) {
case _TriviaCategory():
return $default(_that.id,_that.name,_that.questionCount,_that.image);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  int questionCount,  ApiImage image)?  $default,) {final _that = this;
switch (_that) {
case _TriviaCategory() when $default != null:
return $default(_that.id,_that.name,_that.questionCount,_that.image);case _:
  return null;

}
}

}

/// @nodoc


class _TriviaCategory implements TriviaCategory {
  const _TriviaCategory({required this.id, required this.name, required this.questionCount, required this.image});
  

@override final  String id;
@override final  String name;
@override final  int questionCount;
@override final  ApiImage image;

/// Create a copy of TriviaCategory
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TriviaCategoryCopyWith<_TriviaCategory> get copyWith => __$TriviaCategoryCopyWithImpl<_TriviaCategory>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TriviaCategory&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.questionCount, questionCount) || other.questionCount == questionCount)&&(identical(other.image, image) || other.image == image));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,name,questionCount,image);
}

@override
String toString() {
    return 'TriviaCategory(id: $id, name: $name, questionCount: $questionCount, image: $image)';
}


}

/// @nodoc
abstract mixin class _$TriviaCategoryCopyWith<$Res> implements $TriviaCategoryCopyWith<$Res> {
  factory _$TriviaCategoryCopyWith(_TriviaCategory value, $Res Function(_TriviaCategory) _then) = __$TriviaCategoryCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, int questionCount, ApiImage image
});




}
/// @nodoc
class __$TriviaCategoryCopyWithImpl<$Res>
    implements _$TriviaCategoryCopyWith<$Res> {
  __$TriviaCategoryCopyWithImpl(this._self, this._then);

  final _TriviaCategory _self;
  final $Res Function(_TriviaCategory) _then;

/// Create a copy of TriviaCategory
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? questionCount = null,Object? image = null,}) {
  return _then(_TriviaCategory(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,questionCount: null == questionCount ? _self.questionCount : questionCount // ignore: cast_nullable_to_non_nullable
as int,image: null == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as ApiImage,
  ));
}


}

/// @nodoc
mixin _$TriviaChoice {

 String get id; String get text;
/// Create a copy of TriviaChoice
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TriviaChoiceCopyWith<TriviaChoice> get copyWith => _$TriviaChoiceCopyWithImpl<TriviaChoice>(this as TriviaChoice, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as TriviaChoice;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TriviaChoice&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.text, _this.text) || other.text == _this.text));
}


@override
int get hashCode {
  final _this = this as TriviaChoice;
  return Object.hash(runtimeType,_this.id,_this.text);
}

@override
String toString() {
  final _this = this as TriviaChoice;
  return 'TriviaChoice(id: ${_this.id}, text: ${_this.text})';
}


}

/// @nodoc
abstract mixin class $TriviaChoiceCopyWith<$Res>  {
  factory $TriviaChoiceCopyWith(TriviaChoice value, $Res Function(TriviaChoice) _then) = _$TriviaChoiceCopyWithImpl;
@useResult
$Res call({
 String id, String text
});




}
/// @nodoc
class _$TriviaChoiceCopyWithImpl<$Res>
    implements $TriviaChoiceCopyWith<$Res> {
  _$TriviaChoiceCopyWithImpl(this._self, this._then);

  final TriviaChoice _self;
  final $Res Function(TriviaChoice) _then;

/// Create a copy of TriviaChoice
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? text = null,}) {
  return _then(TriviaChoice(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [TriviaChoice].
extension TriviaChoicePatterns on TriviaChoice {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TriviaChoice value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TriviaChoice() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TriviaChoice value)  $default,){
final _that = this;
switch (_that) {
case _TriviaChoice():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TriviaChoice value)?  $default,){
final _that = this;
switch (_that) {
case _TriviaChoice() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String text)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TriviaChoice() when $default != null:
return $default(_that.id,_that.text);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String text)  $default,) {final _that = this;
switch (_that) {
case _TriviaChoice():
return $default(_that.id,_that.text);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String text)?  $default,) {final _that = this;
switch (_that) {
case _TriviaChoice() when $default != null:
return $default(_that.id,_that.text);case _:
  return null;

}
}

}

/// @nodoc


class _TriviaChoice implements TriviaChoice {
  const _TriviaChoice({required this.id, required this.text});
  

@override final  String id;
@override final  String text;

/// Create a copy of TriviaChoice
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TriviaChoiceCopyWith<_TriviaChoice> get copyWith => __$TriviaChoiceCopyWithImpl<_TriviaChoice>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TriviaChoice&&(identical(other.id, id) || other.id == id)&&(identical(other.text, text) || other.text == text));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,text);
}

@override
String toString() {
    return 'TriviaChoice(id: $id, text: $text)';
}


}

/// @nodoc
abstract mixin class _$TriviaChoiceCopyWith<$Res> implements $TriviaChoiceCopyWith<$Res> {
  factory _$TriviaChoiceCopyWith(_TriviaChoice value, $Res Function(_TriviaChoice) _then) = __$TriviaChoiceCopyWithImpl;
@override @useResult
$Res call({
 String id, String text
});




}
/// @nodoc
class __$TriviaChoiceCopyWithImpl<$Res>
    implements _$TriviaChoiceCopyWith<$Res> {
  __$TriviaChoiceCopyWithImpl(this._self, this._then);

  final _TriviaChoice _self;
  final $Res Function(_TriviaChoice) _then;

/// Create a copy of TriviaChoice
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? text = null,}) {
  return _then(_TriviaChoice(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$TriviaQuestion {

 String get id; String get prompt; List<TriviaChoice> get choices; String get correctChoiceId; int get limitMs; ApiImage? get image;/// The comic the question is about, when it is about one.
 ComicId? get comicId;
/// Create a copy of TriviaQuestion
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TriviaQuestionCopyWith<TriviaQuestion> get copyWith => _$TriviaQuestionCopyWithImpl<TriviaQuestion>(this as TriviaQuestion, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as TriviaQuestion;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TriviaQuestion&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.prompt, _this.prompt) || other.prompt == _this.prompt)&&const DeepCollectionEquality().equals(other.choices, _this.choices)&&(identical(other.correctChoiceId, _this.correctChoiceId) || other.correctChoiceId == _this.correctChoiceId)&&(identical(other.limitMs, _this.limitMs) || other.limitMs == _this.limitMs)&&(identical(other.image, _this.image) || other.image == _this.image)&&(identical(other.comicId, _this.comicId) || other.comicId == _this.comicId));
}


@override
int get hashCode {
  final _this = this as TriviaQuestion;
  return Object.hash(runtimeType,_this.id,_this.prompt,const DeepCollectionEquality().hash(_this.choices),_this.correctChoiceId,_this.limitMs,_this.image,_this.comicId);
}

@override
String toString() {
  final _this = this as TriviaQuestion;
  return 'TriviaQuestion(id: ${_this.id}, prompt: ${_this.prompt}, choices: ${_this.choices}, correctChoiceId: ${_this.correctChoiceId}, limitMs: ${_this.limitMs}, image: ${_this.image}, comicId: ${_this.comicId})';
}


}

/// @nodoc
abstract mixin class $TriviaQuestionCopyWith<$Res>  {
  factory $TriviaQuestionCopyWith(TriviaQuestion value, $Res Function(TriviaQuestion) _then) = _$TriviaQuestionCopyWithImpl;
@useResult
$Res call({
 String id, String prompt, List<TriviaChoice> choices, String correctChoiceId, int limitMs, ApiImage? image, ComicId? comicId
});




}
/// @nodoc
class _$TriviaQuestionCopyWithImpl<$Res>
    implements $TriviaQuestionCopyWith<$Res> {
  _$TriviaQuestionCopyWithImpl(this._self, this._then);

  final TriviaQuestion _self;
  final $Res Function(TriviaQuestion) _then;

/// Create a copy of TriviaQuestion
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? prompt = null,Object? choices = null,Object? correctChoiceId = null,Object? limitMs = null,Object? image = freezed,Object? comicId = freezed,}) {
  return _then(TriviaQuestion(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,prompt: null == prompt ? _self.prompt : prompt // ignore: cast_nullable_to_non_nullable
as String,choices: null == choices ? _self.choices : choices // ignore: cast_nullable_to_non_nullable
as List<TriviaChoice>,correctChoiceId: null == correctChoiceId ? _self.correctChoiceId : correctChoiceId // ignore: cast_nullable_to_non_nullable
as String,limitMs: null == limitMs ? _self.limitMs : limitMs // ignore: cast_nullable_to_non_nullable
as int,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as ApiImage?,comicId: freezed == comicId ? _self.comicId : comicId // ignore: cast_nullable_to_non_nullable
as ComicId?,
  ));
}

}


/// Adds pattern-matching-related methods to [TriviaQuestion].
extension TriviaQuestionPatterns on TriviaQuestion {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TriviaQuestion value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TriviaQuestion() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TriviaQuestion value)  $default,){
final _that = this;
switch (_that) {
case _TriviaQuestion():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TriviaQuestion value)?  $default,){
final _that = this;
switch (_that) {
case _TriviaQuestion() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String prompt,  List<TriviaChoice> choices,  String correctChoiceId,  int limitMs,  ApiImage? image,  ComicId? comicId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TriviaQuestion() when $default != null:
return $default(_that.id,_that.prompt,_that.choices,_that.correctChoiceId,_that.limitMs,_that.image,_that.comicId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String prompt,  List<TriviaChoice> choices,  String correctChoiceId,  int limitMs,  ApiImage? image,  ComicId? comicId)  $default,) {final _that = this;
switch (_that) {
case _TriviaQuestion():
return $default(_that.id,_that.prompt,_that.choices,_that.correctChoiceId,_that.limitMs,_that.image,_that.comicId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String prompt,  List<TriviaChoice> choices,  String correctChoiceId,  int limitMs,  ApiImage? image,  ComicId? comicId)?  $default,) {final _that = this;
switch (_that) {
case _TriviaQuestion() when $default != null:
return $default(_that.id,_that.prompt,_that.choices,_that.correctChoiceId,_that.limitMs,_that.image,_that.comicId);case _:
  return null;

}
}

}

/// @nodoc


class _TriviaQuestion implements TriviaQuestion {
  const _TriviaQuestion({required this.id, required this.prompt, required  List<TriviaChoice> choices, required this.correctChoiceId, required this.limitMs, this.image, this.comicId}): _choices = choices;
  

@override final  String id;
@override final  String prompt;
 final  List<TriviaChoice> _choices;
@override List<TriviaChoice> get choices {
  if (_choices is EqualUnmodifiableListView) return _choices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_choices);
}

@override final  String correctChoiceId;
@override final  int limitMs;
@override final  ApiImage? image;
/// The comic the question is about, when it is about one.
@override final  ComicId? comicId;

/// Create a copy of TriviaQuestion
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TriviaQuestionCopyWith<_TriviaQuestion> get copyWith => __$TriviaQuestionCopyWithImpl<_TriviaQuestion>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TriviaQuestion&&(identical(other.id, id) || other.id == id)&&(identical(other.prompt, prompt) || other.prompt == prompt)&&const DeepCollectionEquality().equals(other.choices, _choices)&&(identical(other.correctChoiceId, correctChoiceId) || other.correctChoiceId == correctChoiceId)&&(identical(other.limitMs, limitMs) || other.limitMs == limitMs)&&(identical(other.image, image) || other.image == image)&&(identical(other.comicId, comicId) || other.comicId == comicId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,prompt,const DeepCollectionEquality().hash(_choices),correctChoiceId,limitMs,image,comicId);
}

@override
String toString() {
    return 'TriviaQuestion(id: $id, prompt: $prompt, choices: $choices, correctChoiceId: $correctChoiceId, limitMs: $limitMs, image: $image, comicId: $comicId)';
}


}

/// @nodoc
abstract mixin class _$TriviaQuestionCopyWith<$Res> implements $TriviaQuestionCopyWith<$Res> {
  factory _$TriviaQuestionCopyWith(_TriviaQuestion value, $Res Function(_TriviaQuestion) _then) = __$TriviaQuestionCopyWithImpl;
@override @useResult
$Res call({
 String id, String prompt, List<TriviaChoice> choices, String correctChoiceId, int limitMs, ApiImage? image, ComicId? comicId
});




}
/// @nodoc
class __$TriviaQuestionCopyWithImpl<$Res>
    implements _$TriviaQuestionCopyWith<$Res> {
  __$TriviaQuestionCopyWithImpl(this._self, this._then);

  final _TriviaQuestion _self;
  final $Res Function(_TriviaQuestion) _then;

/// Create a copy of TriviaQuestion
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? prompt = null,Object? choices = null,Object? correctChoiceId = null,Object? limitMs = null,Object? image = freezed,Object? comicId = freezed,}) {
  return _then(_TriviaQuestion(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,prompt: null == prompt ? _self.prompt : prompt // ignore: cast_nullable_to_non_nullable
as String,choices: null == choices ? _self._choices : choices // ignore: cast_nullable_to_non_nullable
as List<TriviaChoice>,correctChoiceId: null == correctChoiceId ? _self.correctChoiceId : correctChoiceId // ignore: cast_nullable_to_non_nullable
as String,limitMs: null == limitMs ? _self.limitMs : limitMs // ignore: cast_nullable_to_non_nullable
as int,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as ApiImage?,comicId: freezed == comicId ? _self.comicId : comicId // ignore: cast_nullable_to_non_nullable
as ComicId?,
  ));
}


}

/// @nodoc
mixin _$TriviaRound {

 String get id; String get category; TriviaDifficulty get difficulty; int get seed; List<TriviaQuestion> get questions;
/// Create a copy of TriviaRound
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TriviaRoundCopyWith<TriviaRound> get copyWith => _$TriviaRoundCopyWithImpl<TriviaRound>(this as TriviaRound, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as TriviaRound;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TriviaRound&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.difficulty, _this.difficulty) || other.difficulty == _this.difficulty)&&(identical(other.seed, _this.seed) || other.seed == _this.seed)&&const DeepCollectionEquality().equals(other.questions, _this.questions));
}


@override
int get hashCode {
  final _this = this as TriviaRound;
  return Object.hash(runtimeType,_this.id,_this.category,_this.difficulty,_this.seed,const DeepCollectionEquality().hash(_this.questions));
}

@override
String toString() {
  final _this = this as TriviaRound;
  return 'TriviaRound(id: ${_this.id}, category: ${_this.category}, difficulty: ${_this.difficulty}, seed: ${_this.seed}, questions: ${_this.questions})';
}


}

/// @nodoc
abstract mixin class $TriviaRoundCopyWith<$Res>  {
  factory $TriviaRoundCopyWith(TriviaRound value, $Res Function(TriviaRound) _then) = _$TriviaRoundCopyWithImpl;
@useResult
$Res call({
 String id, String category, TriviaDifficulty difficulty, int seed, List<TriviaQuestion> questions
});




}
/// @nodoc
class _$TriviaRoundCopyWithImpl<$Res>
    implements $TriviaRoundCopyWith<$Res> {
  _$TriviaRoundCopyWithImpl(this._self, this._then);

  final TriviaRound _self;
  final $Res Function(TriviaRound) _then;

/// Create a copy of TriviaRound
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? category = null,Object? difficulty = null,Object? seed = null,Object? questions = null,}) {
  return _then(TriviaRound(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,difficulty: null == difficulty ? _self.difficulty : difficulty // ignore: cast_nullable_to_non_nullable
as TriviaDifficulty,seed: null == seed ? _self.seed : seed // ignore: cast_nullable_to_non_nullable
as int,questions: null == questions ? _self.questions : questions // ignore: cast_nullable_to_non_nullable
as List<TriviaQuestion>,
  ));
}

}


/// Adds pattern-matching-related methods to [TriviaRound].
extension TriviaRoundPatterns on TriviaRound {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TriviaRound value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TriviaRound() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TriviaRound value)  $default,){
final _that = this;
switch (_that) {
case _TriviaRound():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TriviaRound value)?  $default,){
final _that = this;
switch (_that) {
case _TriviaRound() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String category,  TriviaDifficulty difficulty,  int seed,  List<TriviaQuestion> questions)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TriviaRound() when $default != null:
return $default(_that.id,_that.category,_that.difficulty,_that.seed,_that.questions);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String category,  TriviaDifficulty difficulty,  int seed,  List<TriviaQuestion> questions)  $default,) {final _that = this;
switch (_that) {
case _TriviaRound():
return $default(_that.id,_that.category,_that.difficulty,_that.seed,_that.questions);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String category,  TriviaDifficulty difficulty,  int seed,  List<TriviaQuestion> questions)?  $default,) {final _that = this;
switch (_that) {
case _TriviaRound() when $default != null:
return $default(_that.id,_that.category,_that.difficulty,_that.seed,_that.questions);case _:
  return null;

}
}

}

/// @nodoc


class _TriviaRound implements TriviaRound {
  const _TriviaRound({required this.id, required this.category, required this.difficulty, required this.seed, required  List<TriviaQuestion> questions}): _questions = questions;
  

@override final  String id;
@override final  String category;
@override final  TriviaDifficulty difficulty;
@override final  int seed;
 final  List<TriviaQuestion> _questions;
@override List<TriviaQuestion> get questions {
  if (_questions is EqualUnmodifiableListView) return _questions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_questions);
}


/// Create a copy of TriviaRound
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TriviaRoundCopyWith<_TriviaRound> get copyWith => __$TriviaRoundCopyWithImpl<_TriviaRound>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TriviaRound&&(identical(other.id, id) || other.id == id)&&(identical(other.category, category) || other.category == category)&&(identical(other.difficulty, difficulty) || other.difficulty == difficulty)&&(identical(other.seed, seed) || other.seed == seed)&&const DeepCollectionEquality().equals(other.questions, _questions));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,category,difficulty,seed,const DeepCollectionEquality().hash(_questions));
}

@override
String toString() {
    return 'TriviaRound(id: $id, category: $category, difficulty: $difficulty, seed: $seed, questions: $questions)';
}


}

/// @nodoc
abstract mixin class _$TriviaRoundCopyWith<$Res> implements $TriviaRoundCopyWith<$Res> {
  factory _$TriviaRoundCopyWith(_TriviaRound value, $Res Function(_TriviaRound) _then) = __$TriviaRoundCopyWithImpl;
@override @useResult
$Res call({
 String id, String category, TriviaDifficulty difficulty, int seed, List<TriviaQuestion> questions
});




}
/// @nodoc
class __$TriviaRoundCopyWithImpl<$Res>
    implements _$TriviaRoundCopyWith<$Res> {
  __$TriviaRoundCopyWithImpl(this._self, this._then);

  final _TriviaRound _self;
  final $Res Function(_TriviaRound) _then;

/// Create a copy of TriviaRound
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? category = null,Object? difficulty = null,Object? seed = null,Object? questions = null,}) {
  return _then(_TriviaRound(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,difficulty: null == difficulty ? _self.difficulty : difficulty // ignore: cast_nullable_to_non_nullable
as TriviaDifficulty,seed: null == seed ? _self.seed : seed // ignore: cast_nullable_to_non_nullable
as int,questions: null == questions ? _self._questions : questions // ignore: cast_nullable_to_non_nullable
as List<TriviaQuestion>,
  ));
}


}

/// @nodoc
mixin _$ServerResult {

 int get score; int get correct; int get bestScore; bool get isNewBest;/// Each answer's points, in round order.
 List<int> get points;
/// Create a copy of ServerResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ServerResultCopyWith<ServerResult> get copyWith => _$ServerResultCopyWithImpl<ServerResult>(this as ServerResult, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ServerResult;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ServerResult&&(identical(other.score, _this.score) || other.score == _this.score)&&(identical(other.correct, _this.correct) || other.correct == _this.correct)&&(identical(other.bestScore, _this.bestScore) || other.bestScore == _this.bestScore)&&(identical(other.isNewBest, _this.isNewBest) || other.isNewBest == _this.isNewBest)&&const DeepCollectionEquality().equals(other.points, _this.points));
}


@override
int get hashCode {
  final _this = this as ServerResult;
  return Object.hash(runtimeType,_this.score,_this.correct,_this.bestScore,_this.isNewBest,const DeepCollectionEquality().hash(_this.points));
}

@override
String toString() {
  final _this = this as ServerResult;
  return 'ServerResult(score: ${_this.score}, correct: ${_this.correct}, bestScore: ${_this.bestScore}, isNewBest: ${_this.isNewBest}, points: ${_this.points})';
}


}

/// @nodoc
abstract mixin class $ServerResultCopyWith<$Res>  {
  factory $ServerResultCopyWith(ServerResult value, $Res Function(ServerResult) _then) = _$ServerResultCopyWithImpl;
@useResult
$Res call({
 int score, int correct, int bestScore, bool isNewBest, List<int> points
});




}
/// @nodoc
class _$ServerResultCopyWithImpl<$Res>
    implements $ServerResultCopyWith<$Res> {
  _$ServerResultCopyWithImpl(this._self, this._then);

  final ServerResult _self;
  final $Res Function(ServerResult) _then;

/// Create a copy of ServerResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? score = null,Object? correct = null,Object? bestScore = null,Object? isNewBest = null,Object? points = null,}) {
  return _then(ServerResult(
score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as int,correct: null == correct ? _self.correct : correct // ignore: cast_nullable_to_non_nullable
as int,bestScore: null == bestScore ? _self.bestScore : bestScore // ignore: cast_nullable_to_non_nullable
as int,isNewBest: null == isNewBest ? _self.isNewBest : isNewBest // ignore: cast_nullable_to_non_nullable
as bool,points: null == points ? _self.points : points // ignore: cast_nullable_to_non_nullable
as List<int>,
  ));
}

}


/// Adds pattern-matching-related methods to [ServerResult].
extension ServerResultPatterns on ServerResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ServerResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ServerResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ServerResult value)  $default,){
final _that = this;
switch (_that) {
case _ServerResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ServerResult value)?  $default,){
final _that = this;
switch (_that) {
case _ServerResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int score,  int correct,  int bestScore,  bool isNewBest,  List<int> points)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ServerResult() when $default != null:
return $default(_that.score,_that.correct,_that.bestScore,_that.isNewBest,_that.points);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int score,  int correct,  int bestScore,  bool isNewBest,  List<int> points)  $default,) {final _that = this;
switch (_that) {
case _ServerResult():
return $default(_that.score,_that.correct,_that.bestScore,_that.isNewBest,_that.points);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int score,  int correct,  int bestScore,  bool isNewBest,  List<int> points)?  $default,) {final _that = this;
switch (_that) {
case _ServerResult() when $default != null:
return $default(_that.score,_that.correct,_that.bestScore,_that.isNewBest,_that.points);case _:
  return null;

}
}

}

/// @nodoc


class _ServerResult implements ServerResult {
  const _ServerResult({required this.score, required this.correct, required this.bestScore, required this.isNewBest, required  List<int> points}): _points = points;
  

@override final  int score;
@override final  int correct;
@override final  int bestScore;
@override final  bool isNewBest;
/// Each answer's points, in round order.
 final  List<int> _points;
/// Each answer's points, in round order.
@override List<int> get points {
  if (_points is EqualUnmodifiableListView) return _points;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_points);
}


/// Create a copy of ServerResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ServerResultCopyWith<_ServerResult> get copyWith => __$ServerResultCopyWithImpl<_ServerResult>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ServerResult&&(identical(other.score, score) || other.score == score)&&(identical(other.correct, correct) || other.correct == correct)&&(identical(other.bestScore, bestScore) || other.bestScore == bestScore)&&(identical(other.isNewBest, isNewBest) || other.isNewBest == isNewBest)&&const DeepCollectionEquality().equals(other.points, _points));
}


@override
int get hashCode {
    return Object.hash(runtimeType,score,correct,bestScore,isNewBest,const DeepCollectionEquality().hash(_points));
}

@override
String toString() {
    return 'ServerResult(score: $score, correct: $correct, bestScore: $bestScore, isNewBest: $isNewBest, points: $points)';
}


}

/// @nodoc
abstract mixin class _$ServerResultCopyWith<$Res> implements $ServerResultCopyWith<$Res> {
  factory _$ServerResultCopyWith(_ServerResult value, $Res Function(_ServerResult) _then) = __$ServerResultCopyWithImpl;
@override @useResult
$Res call({
 int score, int correct, int bestScore, bool isNewBest, List<int> points
});




}
/// @nodoc
class __$ServerResultCopyWithImpl<$Res>
    implements _$ServerResultCopyWith<$Res> {
  __$ServerResultCopyWithImpl(this._self, this._then);

  final _ServerResult _self;
  final $Res Function(_ServerResult) _then;

/// Create a copy of ServerResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? score = null,Object? correct = null,Object? bestScore = null,Object? isNewBest = null,Object? points = null,}) {
  return _then(_ServerResult(
score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as int,correct: null == correct ? _self.correct : correct // ignore: cast_nullable_to_non_nullable
as int,bestScore: null == bestScore ? _self.bestScore : bestScore // ignore: cast_nullable_to_non_nullable
as int,isNewBest: null == isNewBest ? _self.isNewBest : isNewBest // ignore: cast_nullable_to_non_nullable
as bool,points: null == points ? _self._points : points // ignore: cast_nullable_to_non_nullable
as List<int>,
  ));
}


}

// dart format on
