// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'trivia_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CategoryDto {

 String get id; String get name; int get questionCount; String get imageUrl;
/// Create a copy of CategoryDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CategoryDtoCopyWith<CategoryDto> get copyWith => _$CategoryDtoCopyWithImpl<CategoryDto>(this as CategoryDto, _$identity);

  /// Serializes this CategoryDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CategoryDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CategoryDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.questionCount, _this.questionCount) || other.questionCount == _this.questionCount)&&(identical(other.imageUrl, _this.imageUrl) || other.imageUrl == _this.imageUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CategoryDto;
  return Object.hash(runtimeType,_this.id,_this.name,_this.questionCount,_this.imageUrl);
}

@override
String toString() {
  final _this = this as CategoryDto;
  return 'CategoryDto(id: ${_this.id}, name: ${_this.name}, questionCount: ${_this.questionCount}, imageUrl: ${_this.imageUrl})';
}


}

/// @nodoc
abstract mixin class $CategoryDtoCopyWith<$Res>  {
  factory $CategoryDtoCopyWith(CategoryDto value, $Res Function(CategoryDto) _then) = _$CategoryDtoCopyWithImpl;
@useResult
$Res call({
 String id, String name, int questionCount, String imageUrl
});




}
/// @nodoc
class _$CategoryDtoCopyWithImpl<$Res>
    implements $CategoryDtoCopyWith<$Res> {
  _$CategoryDtoCopyWithImpl(this._self, this._then);

  final CategoryDto _self;
  final $Res Function(CategoryDto) _then;

/// Create a copy of CategoryDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? questionCount = null,Object? imageUrl = null,}) {
  return _then(CategoryDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,questionCount: null == questionCount ? _self.questionCount : questionCount // ignore: cast_nullable_to_non_nullable
as int,imageUrl: null == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [CategoryDto].
extension CategoryDtoPatterns on CategoryDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CategoryDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CategoryDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CategoryDto value)  $default,){
final _that = this;
switch (_that) {
case _CategoryDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CategoryDto value)?  $default,){
final _that = this;
switch (_that) {
case _CategoryDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  int questionCount,  String imageUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CategoryDto() when $default != null:
return $default(_that.id,_that.name,_that.questionCount,_that.imageUrl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  int questionCount,  String imageUrl)  $default,) {final _that = this;
switch (_that) {
case _CategoryDto():
return $default(_that.id,_that.name,_that.questionCount,_that.imageUrl);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  int questionCount,  String imageUrl)?  $default,) {final _that = this;
switch (_that) {
case _CategoryDto() when $default != null:
return $default(_that.id,_that.name,_that.questionCount,_that.imageUrl);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CategoryDto implements CategoryDto {
  const _CategoryDto({required this.id, required this.name, required this.questionCount, required this.imageUrl});
  factory _CategoryDto.fromJson(Map<String, dynamic> json) => _$CategoryDtoFromJson(json);

@override final  String id;
@override final  String name;
@override final  int questionCount;
@override final  String imageUrl;

/// Create a copy of CategoryDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CategoryDtoCopyWith<_CategoryDto> get copyWith => __$CategoryDtoCopyWithImpl<_CategoryDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CategoryDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CategoryDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.questionCount, questionCount) || other.questionCount == questionCount)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,questionCount,imageUrl);
}

@override
String toString() {
    return 'CategoryDto(id: $id, name: $name, questionCount: $questionCount, imageUrl: $imageUrl)';
}


}

/// @nodoc
abstract mixin class _$CategoryDtoCopyWith<$Res> implements $CategoryDtoCopyWith<$Res> {
  factory _$CategoryDtoCopyWith(_CategoryDto value, $Res Function(_CategoryDto) _then) = __$CategoryDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, int questionCount, String imageUrl
});




}
/// @nodoc
class __$CategoryDtoCopyWithImpl<$Res>
    implements _$CategoryDtoCopyWith<$Res> {
  __$CategoryDtoCopyWithImpl(this._self, this._then);

  final _CategoryDto _self;
  final $Res Function(_CategoryDto) _then;

/// Create a copy of CategoryDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? questionCount = null,Object? imageUrl = null,}) {
  return _then(_CategoryDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,questionCount: null == questionCount ? _self.questionCount : questionCount // ignore: cast_nullable_to_non_nullable
as int,imageUrl: null == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$CategoriesDto {

 List<CategoryDto> get categories;
/// Create a copy of CategoriesDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CategoriesDtoCopyWith<CategoriesDto> get copyWith => _$CategoriesDtoCopyWithImpl<CategoriesDto>(this as CategoriesDto, _$identity);

  /// Serializes this CategoriesDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CategoriesDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CategoriesDto&&const DeepCollectionEquality().equals(other.categories, _this.categories));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CategoriesDto;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.categories));
}

@override
String toString() {
  final _this = this as CategoriesDto;
  return 'CategoriesDto(categories: ${_this.categories})';
}


}

/// @nodoc
abstract mixin class $CategoriesDtoCopyWith<$Res>  {
  factory $CategoriesDtoCopyWith(CategoriesDto value, $Res Function(CategoriesDto) _then) = _$CategoriesDtoCopyWithImpl;
@useResult
$Res call({
 List<CategoryDto> categories
});




}
/// @nodoc
class _$CategoriesDtoCopyWithImpl<$Res>
    implements $CategoriesDtoCopyWith<$Res> {
  _$CategoriesDtoCopyWithImpl(this._self, this._then);

  final CategoriesDto _self;
  final $Res Function(CategoriesDto) _then;

/// Create a copy of CategoriesDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? categories = null,}) {
  return _then(CategoriesDto(
categories: null == categories ? _self.categories : categories // ignore: cast_nullable_to_non_nullable
as List<CategoryDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [CategoriesDto].
extension CategoriesDtoPatterns on CategoriesDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CategoriesDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CategoriesDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CategoriesDto value)  $default,){
final _that = this;
switch (_that) {
case _CategoriesDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CategoriesDto value)?  $default,){
final _that = this;
switch (_that) {
case _CategoriesDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<CategoryDto> categories)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CategoriesDto() when $default != null:
return $default(_that.categories);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<CategoryDto> categories)  $default,) {final _that = this;
switch (_that) {
case _CategoriesDto():
return $default(_that.categories);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<CategoryDto> categories)?  $default,) {final _that = this;
switch (_that) {
case _CategoriesDto() when $default != null:
return $default(_that.categories);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _CategoriesDto implements CategoriesDto {
  const _CategoriesDto({required  List<CategoryDto> categories}): _categories = categories;
  factory _CategoriesDto.fromJson(Map<String, dynamic> json) => _$CategoriesDtoFromJson(json);

 final  List<CategoryDto> _categories;
@override List<CategoryDto> get categories {
  if (_categories is EqualUnmodifiableListView) return _categories;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_categories);
}


/// Create a copy of CategoriesDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CategoriesDtoCopyWith<_CategoriesDto> get copyWith => __$CategoriesDtoCopyWithImpl<_CategoriesDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CategoriesDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CategoriesDto&&const DeepCollectionEquality().equals(other.categories, _categories));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_categories));
}

@override
String toString() {
    return 'CategoriesDto(categories: $categories)';
}


}

/// @nodoc
abstract mixin class _$CategoriesDtoCopyWith<$Res> implements $CategoriesDtoCopyWith<$Res> {
  factory _$CategoriesDtoCopyWith(_CategoriesDto value, $Res Function(_CategoriesDto) _then) = __$CategoriesDtoCopyWithImpl;
@override @useResult
$Res call({
 List<CategoryDto> categories
});




}
/// @nodoc
class __$CategoriesDtoCopyWithImpl<$Res>
    implements _$CategoriesDtoCopyWith<$Res> {
  __$CategoriesDtoCopyWithImpl(this._self, this._then);

  final _CategoriesDto _self;
  final $Res Function(_CategoriesDto) _then;

/// Create a copy of CategoriesDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? categories = null,}) {
  return _then(_CategoriesDto(
categories: null == categories ? _self._categories : categories // ignore: cast_nullable_to_non_nullable
as List<CategoryDto>,
  ));
}


}


/// @nodoc
mixin _$ChoiceDto {

 String get id; String get text;
/// Create a copy of ChoiceDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChoiceDtoCopyWith<ChoiceDto> get copyWith => _$ChoiceDtoCopyWithImpl<ChoiceDto>(this as ChoiceDto, _$identity);

  /// Serializes this ChoiceDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ChoiceDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChoiceDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.text, _this.text) || other.text == _this.text));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ChoiceDto;
  return Object.hash(runtimeType,_this.id,_this.text);
}

@override
String toString() {
  final _this = this as ChoiceDto;
  return 'ChoiceDto(id: ${_this.id}, text: ${_this.text})';
}


}

/// @nodoc
abstract mixin class $ChoiceDtoCopyWith<$Res>  {
  factory $ChoiceDtoCopyWith(ChoiceDto value, $Res Function(ChoiceDto) _then) = _$ChoiceDtoCopyWithImpl;
@useResult
$Res call({
 String id, String text
});




}
/// @nodoc
class _$ChoiceDtoCopyWithImpl<$Res>
    implements $ChoiceDtoCopyWith<$Res> {
  _$ChoiceDtoCopyWithImpl(this._self, this._then);

  final ChoiceDto _self;
  final $Res Function(ChoiceDto) _then;

/// Create a copy of ChoiceDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? text = null,}) {
  return _then(ChoiceDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ChoiceDto].
extension ChoiceDtoPatterns on ChoiceDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChoiceDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChoiceDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChoiceDto value)  $default,){
final _that = this;
switch (_that) {
case _ChoiceDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChoiceDto value)?  $default,){
final _that = this;
switch (_that) {
case _ChoiceDto() when $default != null:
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
case _ChoiceDto() when $default != null:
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
case _ChoiceDto():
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
case _ChoiceDto() when $default != null:
return $default(_that.id,_that.text);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ChoiceDto implements ChoiceDto {
  const _ChoiceDto({required this.id, required this.text});
  factory _ChoiceDto.fromJson(Map<String, dynamic> json) => _$ChoiceDtoFromJson(json);

@override final  String id;
@override final  String text;

/// Create a copy of ChoiceDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChoiceDtoCopyWith<_ChoiceDto> get copyWith => __$ChoiceDtoCopyWithImpl<_ChoiceDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ChoiceDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChoiceDto&&(identical(other.id, id) || other.id == id)&&(identical(other.text, text) || other.text == text));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,text);
}

@override
String toString() {
    return 'ChoiceDto(id: $id, text: $text)';
}


}

/// @nodoc
abstract mixin class _$ChoiceDtoCopyWith<$Res> implements $ChoiceDtoCopyWith<$Res> {
  factory _$ChoiceDtoCopyWith(_ChoiceDto value, $Res Function(_ChoiceDto) _then) = __$ChoiceDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String text
});




}
/// @nodoc
class __$ChoiceDtoCopyWithImpl<$Res>
    implements _$ChoiceDtoCopyWith<$Res> {
  __$ChoiceDtoCopyWithImpl(this._self, this._then);

  final _ChoiceDto _self;
  final $Res Function(_ChoiceDto) _then;

/// Create a copy of ChoiceDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? text = null,}) {
  return _then(_ChoiceDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$QuestionDto {

 String get id; String get category; String get difficulty; String get prompt; List<ChoiceDto> get choices; String get correctChoiceId; int get timeLimitSeconds; String? get imageUrl; int? get comicId;
/// Create a copy of QuestionDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuestionDtoCopyWith<QuestionDto> get copyWith => _$QuestionDtoCopyWithImpl<QuestionDto>(this as QuestionDto, _$identity);

  /// Serializes this QuestionDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as QuestionDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QuestionDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.difficulty, _this.difficulty) || other.difficulty == _this.difficulty)&&(identical(other.prompt, _this.prompt) || other.prompt == _this.prompt)&&const DeepCollectionEquality().equals(other.choices, _this.choices)&&(identical(other.correctChoiceId, _this.correctChoiceId) || other.correctChoiceId == _this.correctChoiceId)&&(identical(other.timeLimitSeconds, _this.timeLimitSeconds) || other.timeLimitSeconds == _this.timeLimitSeconds)&&(identical(other.imageUrl, _this.imageUrl) || other.imageUrl == _this.imageUrl)&&(identical(other.comicId, _this.comicId) || other.comicId == _this.comicId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as QuestionDto;
  return Object.hash(runtimeType,_this.id,_this.category,_this.difficulty,_this.prompt,const DeepCollectionEquality().hash(_this.choices),_this.correctChoiceId,_this.timeLimitSeconds,_this.imageUrl,_this.comicId);
}

@override
String toString() {
  final _this = this as QuestionDto;
  return 'QuestionDto(id: ${_this.id}, category: ${_this.category}, difficulty: ${_this.difficulty}, prompt: ${_this.prompt}, choices: ${_this.choices}, correctChoiceId: ${_this.correctChoiceId}, timeLimitSeconds: ${_this.timeLimitSeconds}, imageUrl: ${_this.imageUrl}, comicId: ${_this.comicId})';
}


}

/// @nodoc
abstract mixin class $QuestionDtoCopyWith<$Res>  {
  factory $QuestionDtoCopyWith(QuestionDto value, $Res Function(QuestionDto) _then) = _$QuestionDtoCopyWithImpl;
@useResult
$Res call({
 String id, String category, String difficulty, String prompt, List<ChoiceDto> choices, String correctChoiceId, int timeLimitSeconds, String? imageUrl, int? comicId
});




}
/// @nodoc
class _$QuestionDtoCopyWithImpl<$Res>
    implements $QuestionDtoCopyWith<$Res> {
  _$QuestionDtoCopyWithImpl(this._self, this._then);

  final QuestionDto _self;
  final $Res Function(QuestionDto) _then;

/// Create a copy of QuestionDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? category = null,Object? difficulty = null,Object? prompt = null,Object? choices = null,Object? correctChoiceId = null,Object? timeLimitSeconds = null,Object? imageUrl = freezed,Object? comicId = freezed,}) {
  return _then(QuestionDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,difficulty: null == difficulty ? _self.difficulty : difficulty // ignore: cast_nullable_to_non_nullable
as String,prompt: null == prompt ? _self.prompt : prompt // ignore: cast_nullable_to_non_nullable
as String,choices: null == choices ? _self.choices : choices // ignore: cast_nullable_to_non_nullable
as List<ChoiceDto>,correctChoiceId: null == correctChoiceId ? _self.correctChoiceId : correctChoiceId // ignore: cast_nullable_to_non_nullable
as String,timeLimitSeconds: null == timeLimitSeconds ? _self.timeLimitSeconds : timeLimitSeconds // ignore: cast_nullable_to_non_nullable
as int,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,comicId: freezed == comicId ? _self.comicId : comicId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [QuestionDto].
extension QuestionDtoPatterns on QuestionDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _QuestionDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _QuestionDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _QuestionDto value)  $default,){
final _that = this;
switch (_that) {
case _QuestionDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _QuestionDto value)?  $default,){
final _that = this;
switch (_that) {
case _QuestionDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String category,  String difficulty,  String prompt,  List<ChoiceDto> choices,  String correctChoiceId,  int timeLimitSeconds,  String? imageUrl,  int? comicId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _QuestionDto() when $default != null:
return $default(_that.id,_that.category,_that.difficulty,_that.prompt,_that.choices,_that.correctChoiceId,_that.timeLimitSeconds,_that.imageUrl,_that.comicId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String category,  String difficulty,  String prompt,  List<ChoiceDto> choices,  String correctChoiceId,  int timeLimitSeconds,  String? imageUrl,  int? comicId)  $default,) {final _that = this;
switch (_that) {
case _QuestionDto():
return $default(_that.id,_that.category,_that.difficulty,_that.prompt,_that.choices,_that.correctChoiceId,_that.timeLimitSeconds,_that.imageUrl,_that.comicId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String category,  String difficulty,  String prompt,  List<ChoiceDto> choices,  String correctChoiceId,  int timeLimitSeconds,  String? imageUrl,  int? comicId)?  $default,) {final _that = this;
switch (_that) {
case _QuestionDto() when $default != null:
return $default(_that.id,_that.category,_that.difficulty,_that.prompt,_that.choices,_that.correctChoiceId,_that.timeLimitSeconds,_that.imageUrl,_that.comicId);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class _QuestionDto implements QuestionDto {
  const _QuestionDto({required this.id, required this.category, required this.difficulty, required this.prompt, required  List<ChoiceDto> choices, required this.correctChoiceId, required this.timeLimitSeconds, this.imageUrl, this.comicId}): _choices = choices;
  factory _QuestionDto.fromJson(Map<String, dynamic> json) => _$QuestionDtoFromJson(json);

@override final  String id;
@override final  String category;
@override final  String difficulty;
@override final  String prompt;
 final  List<ChoiceDto> _choices;
@override List<ChoiceDto> get choices {
  if (_choices is EqualUnmodifiableListView) return _choices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_choices);
}

@override final  String correctChoiceId;
@override final  int timeLimitSeconds;
@override final  String? imageUrl;
@override final  int? comicId;

/// Create a copy of QuestionDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$QuestionDtoCopyWith<_QuestionDto> get copyWith => __$QuestionDtoCopyWithImpl<_QuestionDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$QuestionDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _QuestionDto&&(identical(other.id, id) || other.id == id)&&(identical(other.category, category) || other.category == category)&&(identical(other.difficulty, difficulty) || other.difficulty == difficulty)&&(identical(other.prompt, prompt) || other.prompt == prompt)&&const DeepCollectionEquality().equals(other.choices, _choices)&&(identical(other.correctChoiceId, correctChoiceId) || other.correctChoiceId == correctChoiceId)&&(identical(other.timeLimitSeconds, timeLimitSeconds) || other.timeLimitSeconds == timeLimitSeconds)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.comicId, comicId) || other.comicId == comicId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,category,difficulty,prompt,const DeepCollectionEquality().hash(_choices),correctChoiceId,timeLimitSeconds,imageUrl,comicId);
}

@override
String toString() {
    return 'QuestionDto(id: $id, category: $category, difficulty: $difficulty, prompt: $prompt, choices: $choices, correctChoiceId: $correctChoiceId, timeLimitSeconds: $timeLimitSeconds, imageUrl: $imageUrl, comicId: $comicId)';
}


}

/// @nodoc
abstract mixin class _$QuestionDtoCopyWith<$Res> implements $QuestionDtoCopyWith<$Res> {
  factory _$QuestionDtoCopyWith(_QuestionDto value, $Res Function(_QuestionDto) _then) = __$QuestionDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String category, String difficulty, String prompt, List<ChoiceDto> choices, String correctChoiceId, int timeLimitSeconds, String? imageUrl, int? comicId
});




}
/// @nodoc
class __$QuestionDtoCopyWithImpl<$Res>
    implements _$QuestionDtoCopyWith<$Res> {
  __$QuestionDtoCopyWithImpl(this._self, this._then);

  final _QuestionDto _self;
  final $Res Function(_QuestionDto) _then;

/// Create a copy of QuestionDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? category = null,Object? difficulty = null,Object? prompt = null,Object? choices = null,Object? correctChoiceId = null,Object? timeLimitSeconds = null,Object? imageUrl = freezed,Object? comicId = freezed,}) {
  return _then(_QuestionDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,difficulty: null == difficulty ? _self.difficulty : difficulty // ignore: cast_nullable_to_non_nullable
as String,prompt: null == prompt ? _self.prompt : prompt // ignore: cast_nullable_to_non_nullable
as String,choices: null == choices ? _self._choices : choices // ignore: cast_nullable_to_non_nullable
as List<ChoiceDto>,correctChoiceId: null == correctChoiceId ? _self.correctChoiceId : correctChoiceId // ignore: cast_nullable_to_non_nullable
as String,timeLimitSeconds: null == timeLimitSeconds ? _self.timeLimitSeconds : timeLimitSeconds // ignore: cast_nullable_to_non_nullable
as int,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,comicId: freezed == comicId ? _self.comicId : comicId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$RoundDto {

 String get roundId; String get category; String get difficulty; int get seed; List<QuestionDto> get questions;
/// Create a copy of RoundDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RoundDtoCopyWith<RoundDto> get copyWith => _$RoundDtoCopyWithImpl<RoundDto>(this as RoundDto, _$identity);

  /// Serializes this RoundDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RoundDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RoundDto&&(identical(other.roundId, _this.roundId) || other.roundId == _this.roundId)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.difficulty, _this.difficulty) || other.difficulty == _this.difficulty)&&(identical(other.seed, _this.seed) || other.seed == _this.seed)&&const DeepCollectionEquality().equals(other.questions, _this.questions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RoundDto;
  return Object.hash(runtimeType,_this.roundId,_this.category,_this.difficulty,_this.seed,const DeepCollectionEquality().hash(_this.questions));
}

@override
String toString() {
  final _this = this as RoundDto;
  return 'RoundDto(roundId: ${_this.roundId}, category: ${_this.category}, difficulty: ${_this.difficulty}, seed: ${_this.seed}, questions: ${_this.questions})';
}


}

/// @nodoc
abstract mixin class $RoundDtoCopyWith<$Res>  {
  factory $RoundDtoCopyWith(RoundDto value, $Res Function(RoundDto) _then) = _$RoundDtoCopyWithImpl;
@useResult
$Res call({
 String roundId, String category, String difficulty, int seed, List<QuestionDto> questions
});




}
/// @nodoc
class _$RoundDtoCopyWithImpl<$Res>
    implements $RoundDtoCopyWith<$Res> {
  _$RoundDtoCopyWithImpl(this._self, this._then);

  final RoundDto _self;
  final $Res Function(RoundDto) _then;

/// Create a copy of RoundDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? roundId = null,Object? category = null,Object? difficulty = null,Object? seed = null,Object? questions = null,}) {
  return _then(RoundDto(
roundId: null == roundId ? _self.roundId : roundId // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,difficulty: null == difficulty ? _self.difficulty : difficulty // ignore: cast_nullable_to_non_nullable
as String,seed: null == seed ? _self.seed : seed // ignore: cast_nullable_to_non_nullable
as int,questions: null == questions ? _self.questions : questions // ignore: cast_nullable_to_non_nullable
as List<QuestionDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [RoundDto].
extension RoundDtoPatterns on RoundDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RoundDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RoundDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RoundDto value)  $default,){
final _that = this;
switch (_that) {
case _RoundDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RoundDto value)?  $default,){
final _that = this;
switch (_that) {
case _RoundDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String roundId,  String category,  String difficulty,  int seed,  List<QuestionDto> questions)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RoundDto() when $default != null:
return $default(_that.roundId,_that.category,_that.difficulty,_that.seed,_that.questions);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String roundId,  String category,  String difficulty,  int seed,  List<QuestionDto> questions)  $default,) {final _that = this;
switch (_that) {
case _RoundDto():
return $default(_that.roundId,_that.category,_that.difficulty,_that.seed,_that.questions);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String roundId,  String category,  String difficulty,  int seed,  List<QuestionDto> questions)?  $default,) {final _that = this;
switch (_that) {
case _RoundDto() when $default != null:
return $default(_that.roundId,_that.category,_that.difficulty,_that.seed,_that.questions);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _RoundDto implements RoundDto {
  const _RoundDto({required this.roundId, required this.category, required this.difficulty, required this.seed, required  List<QuestionDto> questions}): _questions = questions;
  factory _RoundDto.fromJson(Map<String, dynamic> json) => _$RoundDtoFromJson(json);

@override final  String roundId;
@override final  String category;
@override final  String difficulty;
@override final  int seed;
 final  List<QuestionDto> _questions;
@override List<QuestionDto> get questions {
  if (_questions is EqualUnmodifiableListView) return _questions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_questions);
}


/// Create a copy of RoundDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RoundDtoCopyWith<_RoundDto> get copyWith => __$RoundDtoCopyWithImpl<_RoundDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RoundDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RoundDto&&(identical(other.roundId, roundId) || other.roundId == roundId)&&(identical(other.category, category) || other.category == category)&&(identical(other.difficulty, difficulty) || other.difficulty == difficulty)&&(identical(other.seed, seed) || other.seed == seed)&&const DeepCollectionEquality().equals(other.questions, _questions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,roundId,category,difficulty,seed,const DeepCollectionEquality().hash(_questions));
}

@override
String toString() {
    return 'RoundDto(roundId: $roundId, category: $category, difficulty: $difficulty, seed: $seed, questions: $questions)';
}


}

/// @nodoc
abstract mixin class _$RoundDtoCopyWith<$Res> implements $RoundDtoCopyWith<$Res> {
  factory _$RoundDtoCopyWith(_RoundDto value, $Res Function(_RoundDto) _then) = __$RoundDtoCopyWithImpl;
@override @useResult
$Res call({
 String roundId, String category, String difficulty, int seed, List<QuestionDto> questions
});




}
/// @nodoc
class __$RoundDtoCopyWithImpl<$Res>
    implements _$RoundDtoCopyWith<$Res> {
  __$RoundDtoCopyWithImpl(this._self, this._then);

  final _RoundDto _self;
  final $Res Function(_RoundDto) _then;

/// Create a copy of RoundDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? roundId = null,Object? category = null,Object? difficulty = null,Object? seed = null,Object? questions = null,}) {
  return _then(_RoundDto(
roundId: null == roundId ? _self.roundId : roundId // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,difficulty: null == difficulty ? _self.difficulty : difficulty // ignore: cast_nullable_to_non_nullable
as String,seed: null == seed ? _self.seed : seed // ignore: cast_nullable_to_non_nullable
as int,questions: null == questions ? _self._questions : questions // ignore: cast_nullable_to_non_nullable
as List<QuestionDto>,
  ));
}


}


/// @nodoc
mixin _$AnswerDto {

 String get questionId; String? get choiceId; int get elapsedMs;@JsonKey(includeIfNull: false) bool? get hint;
/// Create a copy of AnswerDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AnswerDtoCopyWith<AnswerDto> get copyWith => _$AnswerDtoCopyWithImpl<AnswerDto>(this as AnswerDto, _$identity);

  /// Serializes this AnswerDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AnswerDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AnswerDto&&(identical(other.questionId, _this.questionId) || other.questionId == _this.questionId)&&(identical(other.choiceId, _this.choiceId) || other.choiceId == _this.choiceId)&&(identical(other.elapsedMs, _this.elapsedMs) || other.elapsedMs == _this.elapsedMs)&&(identical(other.hint, _this.hint) || other.hint == _this.hint));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AnswerDto;
  return Object.hash(runtimeType,_this.questionId,_this.choiceId,_this.elapsedMs,_this.hint);
}

@override
String toString() {
  final _this = this as AnswerDto;
  return 'AnswerDto(questionId: ${_this.questionId}, choiceId: ${_this.choiceId}, elapsedMs: ${_this.elapsedMs}, hint: ${_this.hint})';
}


}

/// @nodoc
abstract mixin class $AnswerDtoCopyWith<$Res>  {
  factory $AnswerDtoCopyWith(AnswerDto value, $Res Function(AnswerDto) _then) = _$AnswerDtoCopyWithImpl;
@useResult
$Res call({
 String questionId, String? choiceId, int elapsedMs,@JsonKey(includeIfNull: false) bool? hint
});




}
/// @nodoc
class _$AnswerDtoCopyWithImpl<$Res>
    implements $AnswerDtoCopyWith<$Res> {
  _$AnswerDtoCopyWithImpl(this._self, this._then);

  final AnswerDto _self;
  final $Res Function(AnswerDto) _then;

/// Create a copy of AnswerDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? questionId = null,Object? choiceId = freezed,Object? elapsedMs = null,Object? hint = freezed,}) {
  return _then(AnswerDto(
questionId: null == questionId ? _self.questionId : questionId // ignore: cast_nullable_to_non_nullable
as String,choiceId: freezed == choiceId ? _self.choiceId : choiceId // ignore: cast_nullable_to_non_nullable
as String?,elapsedMs: null == elapsedMs ? _self.elapsedMs : elapsedMs // ignore: cast_nullable_to_non_nullable
as int,hint: freezed == hint ? _self.hint : hint // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [AnswerDto].
extension AnswerDtoPatterns on AnswerDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AnswerDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AnswerDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AnswerDto value)  $default,){
final _that = this;
switch (_that) {
case _AnswerDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AnswerDto value)?  $default,){
final _that = this;
switch (_that) {
case _AnswerDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String questionId,  String? choiceId,  int elapsedMs, @JsonKey(includeIfNull: false)  bool? hint)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AnswerDto() when $default != null:
return $default(_that.questionId,_that.choiceId,_that.elapsedMs,_that.hint);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String questionId,  String? choiceId,  int elapsedMs, @JsonKey(includeIfNull: false)  bool? hint)  $default,) {final _that = this;
switch (_that) {
case _AnswerDto():
return $default(_that.questionId,_that.choiceId,_that.elapsedMs,_that.hint);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String questionId,  String? choiceId,  int elapsedMs, @JsonKey(includeIfNull: false)  bool? hint)?  $default,) {final _that = this;
switch (_that) {
case _AnswerDto() when $default != null:
return $default(_that.questionId,_that.choiceId,_that.elapsedMs,_that.hint);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AnswerDto implements AnswerDto {
  const _AnswerDto({required this.questionId, required this.choiceId, required this.elapsedMs, @JsonKey(includeIfNull: false) this.hint});
  factory _AnswerDto.fromJson(Map<String, dynamic> json) => _$AnswerDtoFromJson(json);

@override final  String questionId;
@override final  String? choiceId;
@override final  int elapsedMs;
@override@JsonKey(includeIfNull: false) final  bool? hint;

/// Create a copy of AnswerDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AnswerDtoCopyWith<_AnswerDto> get copyWith => __$AnswerDtoCopyWithImpl<_AnswerDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AnswerDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AnswerDto&&(identical(other.questionId, questionId) || other.questionId == questionId)&&(identical(other.choiceId, choiceId) || other.choiceId == choiceId)&&(identical(other.elapsedMs, elapsedMs) || other.elapsedMs == elapsedMs)&&(identical(other.hint, hint) || other.hint == hint));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,questionId,choiceId,elapsedMs,hint);
}

@override
String toString() {
    return 'AnswerDto(questionId: $questionId, choiceId: $choiceId, elapsedMs: $elapsedMs, hint: $hint)';
}


}

/// @nodoc
abstract mixin class _$AnswerDtoCopyWith<$Res> implements $AnswerDtoCopyWith<$Res> {
  factory _$AnswerDtoCopyWith(_AnswerDto value, $Res Function(_AnswerDto) _then) = __$AnswerDtoCopyWithImpl;
@override @useResult
$Res call({
 String questionId, String? choiceId, int elapsedMs,@JsonKey(includeIfNull: false) bool? hint
});




}
/// @nodoc
class __$AnswerDtoCopyWithImpl<$Res>
    implements _$AnswerDtoCopyWith<$Res> {
  __$AnswerDtoCopyWithImpl(this._self, this._then);

  final _AnswerDto _self;
  final $Res Function(_AnswerDto) _then;

/// Create a copy of AnswerDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? questionId = null,Object? choiceId = freezed,Object? elapsedMs = null,Object? hint = freezed,}) {
  return _then(_AnswerDto(
questionId: null == questionId ? _self.questionId : questionId // ignore: cast_nullable_to_non_nullable
as String,choiceId: freezed == choiceId ? _self.choiceId : choiceId // ignore: cast_nullable_to_non_nullable
as String?,elapsedMs: null == elapsedMs ? _self.elapsedMs : elapsedMs // ignore: cast_nullable_to_non_nullable
as int,hint: freezed == hint ? _self.hint : hint // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}


/// @nodoc
mixin _$ResultRequestDto {

 String get roundId; List<AnswerDto> get answers;
/// Create a copy of ResultRequestDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ResultRequestDtoCopyWith<ResultRequestDto> get copyWith => _$ResultRequestDtoCopyWithImpl<ResultRequestDto>(this as ResultRequestDto, _$identity);

  /// Serializes this ResultRequestDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ResultRequestDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ResultRequestDto&&(identical(other.roundId, _this.roundId) || other.roundId == _this.roundId)&&const DeepCollectionEquality().equals(other.answers, _this.answers));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ResultRequestDto;
  return Object.hash(runtimeType,_this.roundId,const DeepCollectionEquality().hash(_this.answers));
}

@override
String toString() {
  final _this = this as ResultRequestDto;
  return 'ResultRequestDto(roundId: ${_this.roundId}, answers: ${_this.answers})';
}


}

/// @nodoc
abstract mixin class $ResultRequestDtoCopyWith<$Res>  {
  factory $ResultRequestDtoCopyWith(ResultRequestDto value, $Res Function(ResultRequestDto) _then) = _$ResultRequestDtoCopyWithImpl;
@useResult
$Res call({
 String roundId, List<AnswerDto> answers
});




}
/// @nodoc
class _$ResultRequestDtoCopyWithImpl<$Res>
    implements $ResultRequestDtoCopyWith<$Res> {
  _$ResultRequestDtoCopyWithImpl(this._self, this._then);

  final ResultRequestDto _self;
  final $Res Function(ResultRequestDto) _then;

/// Create a copy of ResultRequestDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? roundId = null,Object? answers = null,}) {
  return _then(ResultRequestDto(
roundId: null == roundId ? _self.roundId : roundId // ignore: cast_nullable_to_non_nullable
as String,answers: null == answers ? _self.answers : answers // ignore: cast_nullable_to_non_nullable
as List<AnswerDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [ResultRequestDto].
extension ResultRequestDtoPatterns on ResultRequestDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ResultRequestDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ResultRequestDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ResultRequestDto value)  $default,){
final _that = this;
switch (_that) {
case _ResultRequestDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ResultRequestDto value)?  $default,){
final _that = this;
switch (_that) {
case _ResultRequestDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String roundId,  List<AnswerDto> answers)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ResultRequestDto() when $default != null:
return $default(_that.roundId,_that.answers);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String roundId,  List<AnswerDto> answers)  $default,) {final _that = this;
switch (_that) {
case _ResultRequestDto():
return $default(_that.roundId,_that.answers);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String roundId,  List<AnswerDto> answers)?  $default,) {final _that = this;
switch (_that) {
case _ResultRequestDto() when $default != null:
return $default(_that.roundId,_that.answers);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _ResultRequestDto implements ResultRequestDto {
  const _ResultRequestDto({required this.roundId, required  List<AnswerDto> answers}): _answers = answers;
  factory _ResultRequestDto.fromJson(Map<String, dynamic> json) => _$ResultRequestDtoFromJson(json);

@override final  String roundId;
 final  List<AnswerDto> _answers;
@override List<AnswerDto> get answers {
  if (_answers is EqualUnmodifiableListView) return _answers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_answers);
}


/// Create a copy of ResultRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ResultRequestDtoCopyWith<_ResultRequestDto> get copyWith => __$ResultRequestDtoCopyWithImpl<_ResultRequestDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ResultRequestDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ResultRequestDto&&(identical(other.roundId, roundId) || other.roundId == roundId)&&const DeepCollectionEquality().equals(other.answers, _answers));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,roundId,const DeepCollectionEquality().hash(_answers));
}

@override
String toString() {
    return 'ResultRequestDto(roundId: $roundId, answers: $answers)';
}


}

/// @nodoc
abstract mixin class _$ResultRequestDtoCopyWith<$Res> implements $ResultRequestDtoCopyWith<$Res> {
  factory _$ResultRequestDtoCopyWith(_ResultRequestDto value, $Res Function(_ResultRequestDto) _then) = __$ResultRequestDtoCopyWithImpl;
@override @useResult
$Res call({
 String roundId, List<AnswerDto> answers
});




}
/// @nodoc
class __$ResultRequestDtoCopyWithImpl<$Res>
    implements _$ResultRequestDtoCopyWith<$Res> {
  __$ResultRequestDtoCopyWithImpl(this._self, this._then);

  final _ResultRequestDto _self;
  final $Res Function(_ResultRequestDto) _then;

/// Create a copy of ResultRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? roundId = null,Object? answers = null,}) {
  return _then(_ResultRequestDto(
roundId: null == roundId ? _self.roundId : roundId // ignore: cast_nullable_to_non_nullable
as String,answers: null == answers ? _self._answers : answers // ignore: cast_nullable_to_non_nullable
as List<AnswerDto>,
  ));
}


}


/// @nodoc
mixin _$BreakdownDto {

 String get questionId; String get outcome; int get points; bool? get hint;
/// Create a copy of BreakdownDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BreakdownDtoCopyWith<BreakdownDto> get copyWith => _$BreakdownDtoCopyWithImpl<BreakdownDto>(this as BreakdownDto, _$identity);

  /// Serializes this BreakdownDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BreakdownDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BreakdownDto&&(identical(other.questionId, _this.questionId) || other.questionId == _this.questionId)&&(identical(other.outcome, _this.outcome) || other.outcome == _this.outcome)&&(identical(other.points, _this.points) || other.points == _this.points)&&(identical(other.hint, _this.hint) || other.hint == _this.hint));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BreakdownDto;
  return Object.hash(runtimeType,_this.questionId,_this.outcome,_this.points,_this.hint);
}

@override
String toString() {
  final _this = this as BreakdownDto;
  return 'BreakdownDto(questionId: ${_this.questionId}, outcome: ${_this.outcome}, points: ${_this.points}, hint: ${_this.hint})';
}


}

/// @nodoc
abstract mixin class $BreakdownDtoCopyWith<$Res>  {
  factory $BreakdownDtoCopyWith(BreakdownDto value, $Res Function(BreakdownDto) _then) = _$BreakdownDtoCopyWithImpl;
@useResult
$Res call({
 String questionId, String outcome, int points, bool? hint
});




}
/// @nodoc
class _$BreakdownDtoCopyWithImpl<$Res>
    implements $BreakdownDtoCopyWith<$Res> {
  _$BreakdownDtoCopyWithImpl(this._self, this._then);

  final BreakdownDto _self;
  final $Res Function(BreakdownDto) _then;

/// Create a copy of BreakdownDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? questionId = null,Object? outcome = null,Object? points = null,Object? hint = freezed,}) {
  return _then(BreakdownDto(
questionId: null == questionId ? _self.questionId : questionId // ignore: cast_nullable_to_non_nullable
as String,outcome: null == outcome ? _self.outcome : outcome // ignore: cast_nullable_to_non_nullable
as String,points: null == points ? _self.points : points // ignore: cast_nullable_to_non_nullable
as int,hint: freezed == hint ? _self.hint : hint // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [BreakdownDto].
extension BreakdownDtoPatterns on BreakdownDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BreakdownDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BreakdownDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BreakdownDto value)  $default,){
final _that = this;
switch (_that) {
case _BreakdownDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BreakdownDto value)?  $default,){
final _that = this;
switch (_that) {
case _BreakdownDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String questionId,  String outcome,  int points,  bool? hint)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BreakdownDto() when $default != null:
return $default(_that.questionId,_that.outcome,_that.points,_that.hint);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String questionId,  String outcome,  int points,  bool? hint)  $default,) {final _that = this;
switch (_that) {
case _BreakdownDto():
return $default(_that.questionId,_that.outcome,_that.points,_that.hint);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String questionId,  String outcome,  int points,  bool? hint)?  $default,) {final _that = this;
switch (_that) {
case _BreakdownDto() when $default != null:
return $default(_that.questionId,_that.outcome,_that.points,_that.hint);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(includeIfNull: false)
class _BreakdownDto implements BreakdownDto {
  const _BreakdownDto({required this.questionId, required this.outcome, required this.points, this.hint});
  factory _BreakdownDto.fromJson(Map<String, dynamic> json) => _$BreakdownDtoFromJson(json);

@override final  String questionId;
@override final  String outcome;
@override final  int points;
@override final  bool? hint;

/// Create a copy of BreakdownDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BreakdownDtoCopyWith<_BreakdownDto> get copyWith => __$BreakdownDtoCopyWithImpl<_BreakdownDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BreakdownDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BreakdownDto&&(identical(other.questionId, questionId) || other.questionId == questionId)&&(identical(other.outcome, outcome) || other.outcome == outcome)&&(identical(other.points, points) || other.points == points)&&(identical(other.hint, hint) || other.hint == hint));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,questionId,outcome,points,hint);
}

@override
String toString() {
    return 'BreakdownDto(questionId: $questionId, outcome: $outcome, points: $points, hint: $hint)';
}


}

/// @nodoc
abstract mixin class _$BreakdownDtoCopyWith<$Res> implements $BreakdownDtoCopyWith<$Res> {
  factory _$BreakdownDtoCopyWith(_BreakdownDto value, $Res Function(_BreakdownDto) _then) = __$BreakdownDtoCopyWithImpl;
@override @useResult
$Res call({
 String questionId, String outcome, int points, bool? hint
});




}
/// @nodoc
class __$BreakdownDtoCopyWithImpl<$Res>
    implements _$BreakdownDtoCopyWith<$Res> {
  __$BreakdownDtoCopyWithImpl(this._self, this._then);

  final _BreakdownDto _self;
  final $Res Function(_BreakdownDto) _then;

/// Create a copy of BreakdownDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? questionId = null,Object? outcome = null,Object? points = null,Object? hint = freezed,}) {
  return _then(_BreakdownDto(
questionId: null == questionId ? _self.questionId : questionId // ignore: cast_nullable_to_non_nullable
as String,outcome: null == outcome ? _self.outcome : outcome // ignore: cast_nullable_to_non_nullable
as String,points: null == points ? _self.points : points // ignore: cast_nullable_to_non_nullable
as int,hint: freezed == hint ? _self.hint : hint // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}


/// @nodoc
mixin _$ResultDto {

 String get roundId; String get category; int get score; int get correct; int get bestScore; bool get isNewBest; List<BreakdownDto> get breakdown;
/// Create a copy of ResultDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ResultDtoCopyWith<ResultDto> get copyWith => _$ResultDtoCopyWithImpl<ResultDto>(this as ResultDto, _$identity);

  /// Serializes this ResultDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ResultDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ResultDto&&(identical(other.roundId, _this.roundId) || other.roundId == _this.roundId)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.score, _this.score) || other.score == _this.score)&&(identical(other.correct, _this.correct) || other.correct == _this.correct)&&(identical(other.bestScore, _this.bestScore) || other.bestScore == _this.bestScore)&&(identical(other.isNewBest, _this.isNewBest) || other.isNewBest == _this.isNewBest)&&const DeepCollectionEquality().equals(other.breakdown, _this.breakdown));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ResultDto;
  return Object.hash(runtimeType,_this.roundId,_this.category,_this.score,_this.correct,_this.bestScore,_this.isNewBest,const DeepCollectionEquality().hash(_this.breakdown));
}

@override
String toString() {
  final _this = this as ResultDto;
  return 'ResultDto(roundId: ${_this.roundId}, category: ${_this.category}, score: ${_this.score}, correct: ${_this.correct}, bestScore: ${_this.bestScore}, isNewBest: ${_this.isNewBest}, breakdown: ${_this.breakdown})';
}


}

/// @nodoc
abstract mixin class $ResultDtoCopyWith<$Res>  {
  factory $ResultDtoCopyWith(ResultDto value, $Res Function(ResultDto) _then) = _$ResultDtoCopyWithImpl;
@useResult
$Res call({
 String roundId, String category, int score, int correct, int bestScore, bool isNewBest, List<BreakdownDto> breakdown
});




}
/// @nodoc
class _$ResultDtoCopyWithImpl<$Res>
    implements $ResultDtoCopyWith<$Res> {
  _$ResultDtoCopyWithImpl(this._self, this._then);

  final ResultDto _self;
  final $Res Function(ResultDto) _then;

/// Create a copy of ResultDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? roundId = null,Object? category = null,Object? score = null,Object? correct = null,Object? bestScore = null,Object? isNewBest = null,Object? breakdown = null,}) {
  return _then(ResultDto(
roundId: null == roundId ? _self.roundId : roundId // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as int,correct: null == correct ? _self.correct : correct // ignore: cast_nullable_to_non_nullable
as int,bestScore: null == bestScore ? _self.bestScore : bestScore // ignore: cast_nullable_to_non_nullable
as int,isNewBest: null == isNewBest ? _self.isNewBest : isNewBest // ignore: cast_nullable_to_non_nullable
as bool,breakdown: null == breakdown ? _self.breakdown : breakdown // ignore: cast_nullable_to_non_nullable
as List<BreakdownDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [ResultDto].
extension ResultDtoPatterns on ResultDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ResultDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ResultDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ResultDto value)  $default,){
final _that = this;
switch (_that) {
case _ResultDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ResultDto value)?  $default,){
final _that = this;
switch (_that) {
case _ResultDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String roundId,  String category,  int score,  int correct,  int bestScore,  bool isNewBest,  List<BreakdownDto> breakdown)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ResultDto() when $default != null:
return $default(_that.roundId,_that.category,_that.score,_that.correct,_that.bestScore,_that.isNewBest,_that.breakdown);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String roundId,  String category,  int score,  int correct,  int bestScore,  bool isNewBest,  List<BreakdownDto> breakdown)  $default,) {final _that = this;
switch (_that) {
case _ResultDto():
return $default(_that.roundId,_that.category,_that.score,_that.correct,_that.bestScore,_that.isNewBest,_that.breakdown);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String roundId,  String category,  int score,  int correct,  int bestScore,  bool isNewBest,  List<BreakdownDto> breakdown)?  $default,) {final _that = this;
switch (_that) {
case _ResultDto() when $default != null:
return $default(_that.roundId,_that.category,_that.score,_that.correct,_that.bestScore,_that.isNewBest,_that.breakdown);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _ResultDto implements ResultDto {
  const _ResultDto({required this.roundId, required this.category, required this.score, required this.correct, required this.bestScore, required this.isNewBest, required  List<BreakdownDto> breakdown}): _breakdown = breakdown;
  factory _ResultDto.fromJson(Map<String, dynamic> json) => _$ResultDtoFromJson(json);

@override final  String roundId;
@override final  String category;
@override final  int score;
@override final  int correct;
@override final  int bestScore;
@override final  bool isNewBest;
 final  List<BreakdownDto> _breakdown;
@override List<BreakdownDto> get breakdown {
  if (_breakdown is EqualUnmodifiableListView) return _breakdown;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_breakdown);
}


/// Create a copy of ResultDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ResultDtoCopyWith<_ResultDto> get copyWith => __$ResultDtoCopyWithImpl<_ResultDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ResultDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ResultDto&&(identical(other.roundId, roundId) || other.roundId == roundId)&&(identical(other.category, category) || other.category == category)&&(identical(other.score, score) || other.score == score)&&(identical(other.correct, correct) || other.correct == correct)&&(identical(other.bestScore, bestScore) || other.bestScore == bestScore)&&(identical(other.isNewBest, isNewBest) || other.isNewBest == isNewBest)&&const DeepCollectionEquality().equals(other.breakdown, _breakdown));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,roundId,category,score,correct,bestScore,isNewBest,const DeepCollectionEquality().hash(_breakdown));
}

@override
String toString() {
    return 'ResultDto(roundId: $roundId, category: $category, score: $score, correct: $correct, bestScore: $bestScore, isNewBest: $isNewBest, breakdown: $breakdown)';
}


}

/// @nodoc
abstract mixin class _$ResultDtoCopyWith<$Res> implements $ResultDtoCopyWith<$Res> {
  factory _$ResultDtoCopyWith(_ResultDto value, $Res Function(_ResultDto) _then) = __$ResultDtoCopyWithImpl;
@override @useResult
$Res call({
 String roundId, String category, int score, int correct, int bestScore, bool isNewBest, List<BreakdownDto> breakdown
});




}
/// @nodoc
class __$ResultDtoCopyWithImpl<$Res>
    implements _$ResultDtoCopyWith<$Res> {
  __$ResultDtoCopyWithImpl(this._self, this._then);

  final _ResultDto _self;
  final $Res Function(_ResultDto) _then;

/// Create a copy of ResultDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? roundId = null,Object? category = null,Object? score = null,Object? correct = null,Object? bestScore = null,Object? isNewBest = null,Object? breakdown = null,}) {
  return _then(_ResultDto(
roundId: null == roundId ? _self.roundId : roundId // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as int,correct: null == correct ? _self.correct : correct // ignore: cast_nullable_to_non_nullable
as int,bestScore: null == bestScore ? _self.bestScore : bestScore // ignore: cast_nullable_to_non_nullable
as int,isNewBest: null == isNewBest ? _self.isNewBest : isNewBest // ignore: cast_nullable_to_non_nullable
as bool,breakdown: null == breakdown ? _self._breakdown : breakdown // ignore: cast_nullable_to_non_nullable
as List<BreakdownDto>,
  ));
}


}


/// @nodoc
mixin _$BestDto {

 String get category; int get bestScore;
/// Create a copy of BestDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BestDtoCopyWith<BestDto> get copyWith => _$BestDtoCopyWithImpl<BestDto>(this as BestDto, _$identity);

  /// Serializes this BestDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BestDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BestDto&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.bestScore, _this.bestScore) || other.bestScore == _this.bestScore));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BestDto;
  return Object.hash(runtimeType,_this.category,_this.bestScore);
}

@override
String toString() {
  final _this = this as BestDto;
  return 'BestDto(category: ${_this.category}, bestScore: ${_this.bestScore})';
}


}

/// @nodoc
abstract mixin class $BestDtoCopyWith<$Res>  {
  factory $BestDtoCopyWith(BestDto value, $Res Function(BestDto) _then) = _$BestDtoCopyWithImpl;
@useResult
$Res call({
 String category, int bestScore
});




}
/// @nodoc
class _$BestDtoCopyWithImpl<$Res>
    implements $BestDtoCopyWith<$Res> {
  _$BestDtoCopyWithImpl(this._self, this._then);

  final BestDto _self;
  final $Res Function(BestDto) _then;

/// Create a copy of BestDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? category = null,Object? bestScore = null,}) {
  return _then(BestDto(
category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,bestScore: null == bestScore ? _self.bestScore : bestScore // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [BestDto].
extension BestDtoPatterns on BestDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BestDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BestDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BestDto value)  $default,){
final _that = this;
switch (_that) {
case _BestDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BestDto value)?  $default,){
final _that = this;
switch (_that) {
case _BestDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String category,  int bestScore)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BestDto() when $default != null:
return $default(_that.category,_that.bestScore);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String category,  int bestScore)  $default,) {final _that = this;
switch (_that) {
case _BestDto():
return $default(_that.category,_that.bestScore);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String category,  int bestScore)?  $default,) {final _that = this;
switch (_that) {
case _BestDto() when $default != null:
return $default(_that.category,_that.bestScore);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BestDto implements BestDto {
  const _BestDto({required this.category, required this.bestScore});
  factory _BestDto.fromJson(Map<String, dynamic> json) => _$BestDtoFromJson(json);

@override final  String category;
@override final  int bestScore;

/// Create a copy of BestDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BestDtoCopyWith<_BestDto> get copyWith => __$BestDtoCopyWithImpl<_BestDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BestDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BestDto&&(identical(other.category, category) || other.category == category)&&(identical(other.bestScore, bestScore) || other.bestScore == bestScore));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,category,bestScore);
}

@override
String toString() {
    return 'BestDto(category: $category, bestScore: $bestScore)';
}


}

/// @nodoc
abstract mixin class _$BestDtoCopyWith<$Res> implements $BestDtoCopyWith<$Res> {
  factory _$BestDtoCopyWith(_BestDto value, $Res Function(_BestDto) _then) = __$BestDtoCopyWithImpl;
@override @useResult
$Res call({
 String category, int bestScore
});




}
/// @nodoc
class __$BestDtoCopyWithImpl<$Res>
    implements _$BestDtoCopyWith<$Res> {
  __$BestDtoCopyWithImpl(this._self, this._then);

  final _BestDto _self;
  final $Res Function(_BestDto) _then;

/// Create a copy of BestDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? category = null,Object? bestScore = null,}) {
  return _then(_BestDto(
category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,bestScore: null == bestScore ? _self.bestScore : bestScore // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$BestListDto {

 List<BestDto> get best;
/// Create a copy of BestListDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BestListDtoCopyWith<BestListDto> get copyWith => _$BestListDtoCopyWithImpl<BestListDto>(this as BestListDto, _$identity);

  /// Serializes this BestListDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BestListDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BestListDto&&const DeepCollectionEquality().equals(other.best, _this.best));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BestListDto;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.best));
}

@override
String toString() {
  final _this = this as BestListDto;
  return 'BestListDto(best: ${_this.best})';
}


}

/// @nodoc
abstract mixin class $BestListDtoCopyWith<$Res>  {
  factory $BestListDtoCopyWith(BestListDto value, $Res Function(BestListDto) _then) = _$BestListDtoCopyWithImpl;
@useResult
$Res call({
 List<BestDto> best
});




}
/// @nodoc
class _$BestListDtoCopyWithImpl<$Res>
    implements $BestListDtoCopyWith<$Res> {
  _$BestListDtoCopyWithImpl(this._self, this._then);

  final BestListDto _self;
  final $Res Function(BestListDto) _then;

/// Create a copy of BestListDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? best = null,}) {
  return _then(BestListDto(
best: null == best ? _self.best : best // ignore: cast_nullable_to_non_nullable
as List<BestDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [BestListDto].
extension BestListDtoPatterns on BestListDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BestListDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BestListDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BestListDto value)  $default,){
final _that = this;
switch (_that) {
case _BestListDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BestListDto value)?  $default,){
final _that = this;
switch (_that) {
case _BestListDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<BestDto> best)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BestListDto() when $default != null:
return $default(_that.best);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<BestDto> best)  $default,) {final _that = this;
switch (_that) {
case _BestListDto():
return $default(_that.best);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<BestDto> best)?  $default,) {final _that = this;
switch (_that) {
case _BestListDto() when $default != null:
return $default(_that.best);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _BestListDto implements BestListDto {
  const _BestListDto({required  List<BestDto> best}): _best = best;
  factory _BestListDto.fromJson(Map<String, dynamic> json) => _$BestListDtoFromJson(json);

 final  List<BestDto> _best;
@override List<BestDto> get best {
  if (_best is EqualUnmodifiableListView) return _best;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_best);
}


/// Create a copy of BestListDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BestListDtoCopyWith<_BestListDto> get copyWith => __$BestListDtoCopyWithImpl<_BestListDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BestListDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BestListDto&&const DeepCollectionEquality().equals(other.best, _best));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_best));
}

@override
String toString() {
    return 'BestListDto(best: $best)';
}


}

/// @nodoc
abstract mixin class _$BestListDtoCopyWith<$Res> implements $BestListDtoCopyWith<$Res> {
  factory _$BestListDtoCopyWith(_BestListDto value, $Res Function(_BestListDto) _then) = __$BestListDtoCopyWithImpl;
@override @useResult
$Res call({
 List<BestDto> best
});




}
/// @nodoc
class __$BestListDtoCopyWithImpl<$Res>
    implements _$BestListDtoCopyWith<$Res> {
  __$BestListDtoCopyWithImpl(this._self, this._then);

  final _BestListDto _self;
  final $Res Function(_BestListDto) _then;

/// Create a copy of BestListDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? best = null,}) {
  return _then(_BestListDto(
best: null == best ? _self._best : best // ignore: cast_nullable_to_non_nullable
as List<BestDto>,
  ));
}


}

// dart format on
