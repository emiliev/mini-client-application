// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'comic_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ComicDto {

 int get id; String get title; int get issueNumber; int get seriesId;/// A `YYYY-MM-DD` day. Kept as text: a `DateTime` would not round-trip.
 String get releaseDate; ImageDto get cover; String get description; SeriesRefDto get series; List<CreditDto> get creators; List<int> get characterIds;/// The cast, in `characterIds` order, with what a card shows (T-0041):
/// no request per character.
 List<CastMemberDto> get characters; PriceDto get price; int get pageCount; List<VariantDto> get variants;
/// Create a copy of ComicDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ComicDtoCopyWith<ComicDto> get copyWith => _$ComicDtoCopyWithImpl<ComicDto>(this as ComicDto, _$identity);

  /// Serializes this ComicDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ComicDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ComicDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.issueNumber, _this.issueNumber) || other.issueNumber == _this.issueNumber)&&(identical(other.seriesId, _this.seriesId) || other.seriesId == _this.seriesId)&&(identical(other.releaseDate, _this.releaseDate) || other.releaseDate == _this.releaseDate)&&(identical(other.cover, _this.cover) || other.cover == _this.cover)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.series, _this.series) || other.series == _this.series)&&const DeepCollectionEquality().equals(other.creators, _this.creators)&&const DeepCollectionEquality().equals(other.characterIds, _this.characterIds)&&const DeepCollectionEquality().equals(other.characters, _this.characters)&&(identical(other.price, _this.price) || other.price == _this.price)&&(identical(other.pageCount, _this.pageCount) || other.pageCount == _this.pageCount)&&const DeepCollectionEquality().equals(other.variants, _this.variants));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ComicDto;
  return Object.hash(runtimeType,_this.id,_this.title,_this.issueNumber,_this.seriesId,_this.releaseDate,_this.cover,_this.description,_this.series,const DeepCollectionEquality().hash(_this.creators),const DeepCollectionEquality().hash(_this.characterIds),const DeepCollectionEquality().hash(_this.characters),_this.price,_this.pageCount,const DeepCollectionEquality().hash(_this.variants));
}

@override
String toString() {
  final _this = this as ComicDto;
  return 'ComicDto(id: ${_this.id}, title: ${_this.title}, issueNumber: ${_this.issueNumber}, seriesId: ${_this.seriesId}, releaseDate: ${_this.releaseDate}, cover: ${_this.cover}, description: ${_this.description}, series: ${_this.series}, creators: ${_this.creators}, characterIds: ${_this.characterIds}, characters: ${_this.characters}, price: ${_this.price}, pageCount: ${_this.pageCount}, variants: ${_this.variants})';
}


}

/// @nodoc
abstract mixin class $ComicDtoCopyWith<$Res>  {
  factory $ComicDtoCopyWith(ComicDto value, $Res Function(ComicDto) _then) = _$ComicDtoCopyWithImpl;
@useResult
$Res call({
 int id, String title, int issueNumber, int seriesId, String releaseDate, ImageDto cover, String description, SeriesRefDto series, List<CreditDto> creators, List<int> characterIds, List<CastMemberDto> characters, PriceDto price, int pageCount, List<VariantDto> variants
});


$ImageDtoCopyWith<$Res> get cover;$SeriesRefDtoCopyWith<$Res> get series;$PriceDtoCopyWith<$Res> get price;

}
/// @nodoc
class _$ComicDtoCopyWithImpl<$Res>
    implements $ComicDtoCopyWith<$Res> {
  _$ComicDtoCopyWithImpl(this._self, this._then);

  final ComicDto _self;
  final $Res Function(ComicDto) _then;

/// Create a copy of ComicDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? issueNumber = null,Object? seriesId = null,Object? releaseDate = null,Object? cover = null,Object? description = null,Object? series = null,Object? creators = null,Object? characterIds = null,Object? characters = null,Object? price = null,Object? pageCount = null,Object? variants = null,}) {
  return _then(ComicDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,issueNumber: null == issueNumber ? _self.issueNumber : issueNumber // ignore: cast_nullable_to_non_nullable
as int,seriesId: null == seriesId ? _self.seriesId : seriesId // ignore: cast_nullable_to_non_nullable
as int,releaseDate: null == releaseDate ? _self.releaseDate : releaseDate // ignore: cast_nullable_to_non_nullable
as String,cover: null == cover ? _self.cover : cover // ignore: cast_nullable_to_non_nullable
as ImageDto,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,series: null == series ? _self.series : series // ignore: cast_nullable_to_non_nullable
as SeriesRefDto,creators: null == creators ? _self.creators : creators // ignore: cast_nullable_to_non_nullable
as List<CreditDto>,characterIds: null == characterIds ? _self.characterIds : characterIds // ignore: cast_nullable_to_non_nullable
as List<int>,characters: null == characters ? _self.characters : characters // ignore: cast_nullable_to_non_nullable
as List<CastMemberDto>,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as PriceDto,pageCount: null == pageCount ? _self.pageCount : pageCount // ignore: cast_nullable_to_non_nullable
as int,variants: null == variants ? _self.variants : variants // ignore: cast_nullable_to_non_nullable
as List<VariantDto>,
  ));
}
/// Create a copy of ComicDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ImageDtoCopyWith<$Res> get cover {
  
  return $ImageDtoCopyWith<$Res>(_self.cover, (value) {
    return _then(_self.copyWith(cover: value));
  });
}/// Create a copy of ComicDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SeriesRefDtoCopyWith<$Res> get series {
  
  return $SeriesRefDtoCopyWith<$Res>(_self.series, (value) {
    return _then(_self.copyWith(series: value));
  });
}/// Create a copy of ComicDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PriceDtoCopyWith<$Res> get price {
  
  return $PriceDtoCopyWith<$Res>(_self.price, (value) {
    return _then(_self.copyWith(price: value));
  });
}
}


/// Adds pattern-matching-related methods to [ComicDto].
extension ComicDtoPatterns on ComicDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ComicDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ComicDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ComicDto value)  $default,){
final _that = this;
switch (_that) {
case _ComicDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ComicDto value)?  $default,){
final _that = this;
switch (_that) {
case _ComicDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String title,  int issueNumber,  int seriesId,  String releaseDate,  ImageDto cover,  String description,  SeriesRefDto series,  List<CreditDto> creators,  List<int> characterIds,  List<CastMemberDto> characters,  PriceDto price,  int pageCount,  List<VariantDto> variants)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ComicDto() when $default != null:
return $default(_that.id,_that.title,_that.issueNumber,_that.seriesId,_that.releaseDate,_that.cover,_that.description,_that.series,_that.creators,_that.characterIds,_that.characters,_that.price,_that.pageCount,_that.variants);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String title,  int issueNumber,  int seriesId,  String releaseDate,  ImageDto cover,  String description,  SeriesRefDto series,  List<CreditDto> creators,  List<int> characterIds,  List<CastMemberDto> characters,  PriceDto price,  int pageCount,  List<VariantDto> variants)  $default,) {final _that = this;
switch (_that) {
case _ComicDto():
return $default(_that.id,_that.title,_that.issueNumber,_that.seriesId,_that.releaseDate,_that.cover,_that.description,_that.series,_that.creators,_that.characterIds,_that.characters,_that.price,_that.pageCount,_that.variants);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String title,  int issueNumber,  int seriesId,  String releaseDate,  ImageDto cover,  String description,  SeriesRefDto series,  List<CreditDto> creators,  List<int> characterIds,  List<CastMemberDto> characters,  PriceDto price,  int pageCount,  List<VariantDto> variants)?  $default,) {final _that = this;
switch (_that) {
case _ComicDto() when $default != null:
return $default(_that.id,_that.title,_that.issueNumber,_that.seriesId,_that.releaseDate,_that.cover,_that.description,_that.series,_that.creators,_that.characterIds,_that.characters,_that.price,_that.pageCount,_that.variants);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _ComicDto implements ComicDto {
  const _ComicDto({required this.id, required this.title, required this.issueNumber, required this.seriesId, required this.releaseDate, required this.cover, required this.description, required this.series, required  List<CreditDto> creators, required  List<int> characterIds, required  List<CastMemberDto> characters, required this.price, required this.pageCount, required  List<VariantDto> variants}): _creators = creators,_characterIds = characterIds,_characters = characters,_variants = variants;
  factory _ComicDto.fromJson(Map<String, dynamic> json) => _$ComicDtoFromJson(json);

@override final  int id;
@override final  String title;
@override final  int issueNumber;
@override final  int seriesId;
/// A `YYYY-MM-DD` day. Kept as text: a `DateTime` would not round-trip.
@override final  String releaseDate;
@override final  ImageDto cover;
@override final  String description;
@override final  SeriesRefDto series;
 final  List<CreditDto> _creators;
@override List<CreditDto> get creators {
  if (_creators is EqualUnmodifiableListView) return _creators;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_creators);
}

 final  List<int> _characterIds;
@override List<int> get characterIds {
  if (_characterIds is EqualUnmodifiableListView) return _characterIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_characterIds);
}

/// The cast, in `characterIds` order, with what a card shows (T-0041):
/// no request per character.
 final  List<CastMemberDto> _characters;
/// The cast, in `characterIds` order, with what a card shows (T-0041):
/// no request per character.
@override List<CastMemberDto> get characters {
  if (_characters is EqualUnmodifiableListView) return _characters;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_characters);
}

@override final  PriceDto price;
@override final  int pageCount;
 final  List<VariantDto> _variants;
@override List<VariantDto> get variants {
  if (_variants is EqualUnmodifiableListView) return _variants;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_variants);
}


/// Create a copy of ComicDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ComicDtoCopyWith<_ComicDto> get copyWith => __$ComicDtoCopyWithImpl<_ComicDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ComicDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ComicDto&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.issueNumber, issueNumber) || other.issueNumber == issueNumber)&&(identical(other.seriesId, seriesId) || other.seriesId == seriesId)&&(identical(other.releaseDate, releaseDate) || other.releaseDate == releaseDate)&&(identical(other.cover, cover) || other.cover == cover)&&(identical(other.description, description) || other.description == description)&&(identical(other.series, series) || other.series == series)&&const DeepCollectionEquality().equals(other.creators, _creators)&&const DeepCollectionEquality().equals(other.characterIds, _characterIds)&&const DeepCollectionEquality().equals(other.characters, _characters)&&(identical(other.price, price) || other.price == price)&&(identical(other.pageCount, pageCount) || other.pageCount == pageCount)&&const DeepCollectionEquality().equals(other.variants, _variants));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,issueNumber,seriesId,releaseDate,cover,description,series,const DeepCollectionEquality().hash(_creators),const DeepCollectionEquality().hash(_characterIds),const DeepCollectionEquality().hash(_characters),price,pageCount,const DeepCollectionEquality().hash(_variants));
}

@override
String toString() {
    return 'ComicDto(id: $id, title: $title, issueNumber: $issueNumber, seriesId: $seriesId, releaseDate: $releaseDate, cover: $cover, description: $description, series: $series, creators: $creators, characterIds: $characterIds, characters: $characters, price: $price, pageCount: $pageCount, variants: $variants)';
}


}

/// @nodoc
abstract mixin class _$ComicDtoCopyWith<$Res> implements $ComicDtoCopyWith<$Res> {
  factory _$ComicDtoCopyWith(_ComicDto value, $Res Function(_ComicDto) _then) = __$ComicDtoCopyWithImpl;
@override @useResult
$Res call({
 int id, String title, int issueNumber, int seriesId, String releaseDate, ImageDto cover, String description, SeriesRefDto series, List<CreditDto> creators, List<int> characterIds, List<CastMemberDto> characters, PriceDto price, int pageCount, List<VariantDto> variants
});


@override $ImageDtoCopyWith<$Res> get cover;@override $SeriesRefDtoCopyWith<$Res> get series;@override $PriceDtoCopyWith<$Res> get price;

}
/// @nodoc
class __$ComicDtoCopyWithImpl<$Res>
    implements _$ComicDtoCopyWith<$Res> {
  __$ComicDtoCopyWithImpl(this._self, this._then);

  final _ComicDto _self;
  final $Res Function(_ComicDto) _then;

/// Create a copy of ComicDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? issueNumber = null,Object? seriesId = null,Object? releaseDate = null,Object? cover = null,Object? description = null,Object? series = null,Object? creators = null,Object? characterIds = null,Object? characters = null,Object? price = null,Object? pageCount = null,Object? variants = null,}) {
  return _then(_ComicDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,issueNumber: null == issueNumber ? _self.issueNumber : issueNumber // ignore: cast_nullable_to_non_nullable
as int,seriesId: null == seriesId ? _self.seriesId : seriesId // ignore: cast_nullable_to_non_nullable
as int,releaseDate: null == releaseDate ? _self.releaseDate : releaseDate // ignore: cast_nullable_to_non_nullable
as String,cover: null == cover ? _self.cover : cover // ignore: cast_nullable_to_non_nullable
as ImageDto,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,series: null == series ? _self.series : series // ignore: cast_nullable_to_non_nullable
as SeriesRefDto,creators: null == creators ? _self._creators : creators // ignore: cast_nullable_to_non_nullable
as List<CreditDto>,characterIds: null == characterIds ? _self._characterIds : characterIds // ignore: cast_nullable_to_non_nullable
as List<int>,characters: null == characters ? _self._characters : characters // ignore: cast_nullable_to_non_nullable
as List<CastMemberDto>,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as PriceDto,pageCount: null == pageCount ? _self.pageCount : pageCount // ignore: cast_nullable_to_non_nullable
as int,variants: null == variants ? _self._variants : variants // ignore: cast_nullable_to_non_nullable
as List<VariantDto>,
  ));
}

/// Create a copy of ComicDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ImageDtoCopyWith<$Res> get cover {
  
  return $ImageDtoCopyWith<$Res>(_self.cover, (value) {
    return _then(_self.copyWith(cover: value));
  });
}/// Create a copy of ComicDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SeriesRefDtoCopyWith<$Res> get series {
  
  return $SeriesRefDtoCopyWith<$Res>(_self.series, (value) {
    return _then(_self.copyWith(series: value));
  });
}/// Create a copy of ComicDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PriceDtoCopyWith<$Res> get price {
  
  return $PriceDtoCopyWith<$Res>(_self.price, (value) {
    return _then(_self.copyWith(price: value));
  });
}
}


/// @nodoc
mixin _$ImageDto {

 String get path; String get variant;
/// Create a copy of ImageDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ImageDtoCopyWith<ImageDto> get copyWith => _$ImageDtoCopyWithImpl<ImageDto>(this as ImageDto, _$identity);

  /// Serializes this ImageDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ImageDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ImageDto&&(identical(other.path, _this.path) || other.path == _this.path)&&(identical(other.variant, _this.variant) || other.variant == _this.variant));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ImageDto;
  return Object.hash(runtimeType,_this.path,_this.variant);
}

@override
String toString() {
  final _this = this as ImageDto;
  return 'ImageDto(path: ${_this.path}, variant: ${_this.variant})';
}


}

/// @nodoc
abstract mixin class $ImageDtoCopyWith<$Res>  {
  factory $ImageDtoCopyWith(ImageDto value, $Res Function(ImageDto) _then) = _$ImageDtoCopyWithImpl;
@useResult
$Res call({
 String path, String variant
});




}
/// @nodoc
class _$ImageDtoCopyWithImpl<$Res>
    implements $ImageDtoCopyWith<$Res> {
  _$ImageDtoCopyWithImpl(this._self, this._then);

  final ImageDto _self;
  final $Res Function(ImageDto) _then;

/// Create a copy of ImageDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? path = null,Object? variant = null,}) {
  return _then(ImageDto(
path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,variant: null == variant ? _self.variant : variant // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ImageDto].
extension ImageDtoPatterns on ImageDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ImageDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ImageDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ImageDto value)  $default,){
final _that = this;
switch (_that) {
case _ImageDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ImageDto value)?  $default,){
final _that = this;
switch (_that) {
case _ImageDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String path,  String variant)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ImageDto() when $default != null:
return $default(_that.path,_that.variant);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String path,  String variant)  $default,) {final _that = this;
switch (_that) {
case _ImageDto():
return $default(_that.path,_that.variant);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String path,  String variant)?  $default,) {final _that = this;
switch (_that) {
case _ImageDto() when $default != null:
return $default(_that.path,_that.variant);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ImageDto implements ImageDto {
  const _ImageDto({required this.path, required this.variant});
  factory _ImageDto.fromJson(Map<String, dynamic> json) => _$ImageDtoFromJson(json);

@override final  String path;
@override final  String variant;

/// Create a copy of ImageDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ImageDtoCopyWith<_ImageDto> get copyWith => __$ImageDtoCopyWithImpl<_ImageDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ImageDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ImageDto&&(identical(other.path, path) || other.path == path)&&(identical(other.variant, variant) || other.variant == variant));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,path,variant);
}

@override
String toString() {
    return 'ImageDto(path: $path, variant: $variant)';
}


}

/// @nodoc
abstract mixin class _$ImageDtoCopyWith<$Res> implements $ImageDtoCopyWith<$Res> {
  factory _$ImageDtoCopyWith(_ImageDto value, $Res Function(_ImageDto) _then) = __$ImageDtoCopyWithImpl;
@override @useResult
$Res call({
 String path, String variant
});




}
/// @nodoc
class __$ImageDtoCopyWithImpl<$Res>
    implements _$ImageDtoCopyWith<$Res> {
  __$ImageDtoCopyWithImpl(this._self, this._then);

  final _ImageDto _self;
  final $Res Function(_ImageDto) _then;

/// Create a copy of ImageDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? path = null,Object? variant = null,}) {
  return _then(_ImageDto(
path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,variant: null == variant ? _self.variant : variant // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$SeriesRefDto {

 int get id; String get title;
/// Create a copy of SeriesRefDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SeriesRefDtoCopyWith<SeriesRefDto> get copyWith => _$SeriesRefDtoCopyWithImpl<SeriesRefDto>(this as SeriesRefDto, _$identity);

  /// Serializes this SeriesRefDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SeriesRefDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SeriesRefDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SeriesRefDto;
  return Object.hash(runtimeType,_this.id,_this.title);
}

@override
String toString() {
  final _this = this as SeriesRefDto;
  return 'SeriesRefDto(id: ${_this.id}, title: ${_this.title})';
}


}

/// @nodoc
abstract mixin class $SeriesRefDtoCopyWith<$Res>  {
  factory $SeriesRefDtoCopyWith(SeriesRefDto value, $Res Function(SeriesRefDto) _then) = _$SeriesRefDtoCopyWithImpl;
@useResult
$Res call({
 int id, String title
});




}
/// @nodoc
class _$SeriesRefDtoCopyWithImpl<$Res>
    implements $SeriesRefDtoCopyWith<$Res> {
  _$SeriesRefDtoCopyWithImpl(this._self, this._then);

  final SeriesRefDto _self;
  final $Res Function(SeriesRefDto) _then;

/// Create a copy of SeriesRefDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,}) {
  return _then(SeriesRefDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [SeriesRefDto].
extension SeriesRefDtoPatterns on SeriesRefDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SeriesRefDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SeriesRefDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SeriesRefDto value)  $default,){
final _that = this;
switch (_that) {
case _SeriesRefDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SeriesRefDto value)?  $default,){
final _that = this;
switch (_that) {
case _SeriesRefDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String title)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SeriesRefDto() when $default != null:
return $default(_that.id,_that.title);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String title)  $default,) {final _that = this;
switch (_that) {
case _SeriesRefDto():
return $default(_that.id,_that.title);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String title)?  $default,) {final _that = this;
switch (_that) {
case _SeriesRefDto() when $default != null:
return $default(_that.id,_that.title);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SeriesRefDto implements SeriesRefDto {
  const _SeriesRefDto({required this.id, required this.title});
  factory _SeriesRefDto.fromJson(Map<String, dynamic> json) => _$SeriesRefDtoFromJson(json);

@override final  int id;
@override final  String title;

/// Create a copy of SeriesRefDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SeriesRefDtoCopyWith<_SeriesRefDto> get copyWith => __$SeriesRefDtoCopyWithImpl<_SeriesRefDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SeriesRefDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SeriesRefDto&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title);
}

@override
String toString() {
    return 'SeriesRefDto(id: $id, title: $title)';
}


}

/// @nodoc
abstract mixin class _$SeriesRefDtoCopyWith<$Res> implements $SeriesRefDtoCopyWith<$Res> {
  factory _$SeriesRefDtoCopyWith(_SeriesRefDto value, $Res Function(_SeriesRefDto) _then) = __$SeriesRefDtoCopyWithImpl;
@override @useResult
$Res call({
 int id, String title
});




}
/// @nodoc
class __$SeriesRefDtoCopyWithImpl<$Res>
    implements _$SeriesRefDtoCopyWith<$Res> {
  __$SeriesRefDtoCopyWithImpl(this._self, this._then);

  final _SeriesRefDto _self;
  final $Res Function(_SeriesRefDto) _then;

/// Create a copy of SeriesRefDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,}) {
  return _then(_SeriesRefDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$CreditDto {

 int get id; String get name; String get role;
/// Create a copy of CreditDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreditDtoCopyWith<CreditDto> get copyWith => _$CreditDtoCopyWithImpl<CreditDto>(this as CreditDto, _$identity);

  /// Serializes this CreditDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CreditDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreditDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.role, _this.role) || other.role == _this.role));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CreditDto;
  return Object.hash(runtimeType,_this.id,_this.name,_this.role);
}

@override
String toString() {
  final _this = this as CreditDto;
  return 'CreditDto(id: ${_this.id}, name: ${_this.name}, role: ${_this.role})';
}


}

/// @nodoc
abstract mixin class $CreditDtoCopyWith<$Res>  {
  factory $CreditDtoCopyWith(CreditDto value, $Res Function(CreditDto) _then) = _$CreditDtoCopyWithImpl;
@useResult
$Res call({
 int id, String name, String role
});




}
/// @nodoc
class _$CreditDtoCopyWithImpl<$Res>
    implements $CreditDtoCopyWith<$Res> {
  _$CreditDtoCopyWithImpl(this._self, this._then);

  final CreditDto _self;
  final $Res Function(CreditDto) _then;

/// Create a copy of CreditDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? role = null,}) {
  return _then(CreditDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [CreditDto].
extension CreditDtoPatterns on CreditDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreditDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreditDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreditDto value)  $default,){
final _that = this;
switch (_that) {
case _CreditDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreditDto value)?  $default,){
final _that = this;
switch (_that) {
case _CreditDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  String role)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreditDto() when $default != null:
return $default(_that.id,_that.name,_that.role);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  String role)  $default,) {final _that = this;
switch (_that) {
case _CreditDto():
return $default(_that.id,_that.name,_that.role);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  String role)?  $default,) {final _that = this;
switch (_that) {
case _CreditDto() when $default != null:
return $default(_that.id,_that.name,_that.role);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CreditDto implements CreditDto {
  const _CreditDto({required this.id, required this.name, required this.role});
  factory _CreditDto.fromJson(Map<String, dynamic> json) => _$CreditDtoFromJson(json);

@override final  int id;
@override final  String name;
@override final  String role;

/// Create a copy of CreditDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreditDtoCopyWith<_CreditDto> get copyWith => __$CreditDtoCopyWithImpl<_CreditDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CreditDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreditDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.role, role) || other.role == role));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,role);
}

@override
String toString() {
    return 'CreditDto(id: $id, name: $name, role: $role)';
}


}

/// @nodoc
abstract mixin class _$CreditDtoCopyWith<$Res> implements $CreditDtoCopyWith<$Res> {
  factory _$CreditDtoCopyWith(_CreditDto value, $Res Function(_CreditDto) _then) = __$CreditDtoCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, String role
});




}
/// @nodoc
class __$CreditDtoCopyWithImpl<$Res>
    implements _$CreditDtoCopyWith<$Res> {
  __$CreditDtoCopyWithImpl(this._self, this._then);

  final _CreditDto _self;
  final $Res Function(_CreditDto) _then;

/// Create a copy of CreditDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? role = null,}) {
  return _then(_CreditDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$PriceDto {

 int get amountCents; String get currency;
/// Create a copy of PriceDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PriceDtoCopyWith<PriceDto> get copyWith => _$PriceDtoCopyWithImpl<PriceDto>(this as PriceDto, _$identity);

  /// Serializes this PriceDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PriceDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PriceDto&&(identical(other.amountCents, _this.amountCents) || other.amountCents == _this.amountCents)&&(identical(other.currency, _this.currency) || other.currency == _this.currency));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PriceDto;
  return Object.hash(runtimeType,_this.amountCents,_this.currency);
}

@override
String toString() {
  final _this = this as PriceDto;
  return 'PriceDto(amountCents: ${_this.amountCents}, currency: ${_this.currency})';
}


}

/// @nodoc
abstract mixin class $PriceDtoCopyWith<$Res>  {
  factory $PriceDtoCopyWith(PriceDto value, $Res Function(PriceDto) _then) = _$PriceDtoCopyWithImpl;
@useResult
$Res call({
 int amountCents, String currency
});




}
/// @nodoc
class _$PriceDtoCopyWithImpl<$Res>
    implements $PriceDtoCopyWith<$Res> {
  _$PriceDtoCopyWithImpl(this._self, this._then);

  final PriceDto _self;
  final $Res Function(PriceDto) _then;

/// Create a copy of PriceDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? amountCents = null,Object? currency = null,}) {
  return _then(PriceDto(
amountCents: null == amountCents ? _self.amountCents : amountCents // ignore: cast_nullable_to_non_nullable
as int,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [PriceDto].
extension PriceDtoPatterns on PriceDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PriceDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PriceDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PriceDto value)  $default,){
final _that = this;
switch (_that) {
case _PriceDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PriceDto value)?  $default,){
final _that = this;
switch (_that) {
case _PriceDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int amountCents,  String currency)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PriceDto() when $default != null:
return $default(_that.amountCents,_that.currency);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int amountCents,  String currency)  $default,) {final _that = this;
switch (_that) {
case _PriceDto():
return $default(_that.amountCents,_that.currency);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int amountCents,  String currency)?  $default,) {final _that = this;
switch (_that) {
case _PriceDto() when $default != null:
return $default(_that.amountCents,_that.currency);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PriceDto implements PriceDto {
  const _PriceDto({required this.amountCents, required this.currency});
  factory _PriceDto.fromJson(Map<String, dynamic> json) => _$PriceDtoFromJson(json);

@override final  int amountCents;
@override final  String currency;

/// Create a copy of PriceDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PriceDtoCopyWith<_PriceDto> get copyWith => __$PriceDtoCopyWithImpl<_PriceDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PriceDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PriceDto&&(identical(other.amountCents, amountCents) || other.amountCents == amountCents)&&(identical(other.currency, currency) || other.currency == currency));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,amountCents,currency);
}

@override
String toString() {
    return 'PriceDto(amountCents: $amountCents, currency: $currency)';
}


}

/// @nodoc
abstract mixin class _$PriceDtoCopyWith<$Res> implements $PriceDtoCopyWith<$Res> {
  factory _$PriceDtoCopyWith(_PriceDto value, $Res Function(_PriceDto) _then) = __$PriceDtoCopyWithImpl;
@override @useResult
$Res call({
 int amountCents, String currency
});




}
/// @nodoc
class __$PriceDtoCopyWithImpl<$Res>
    implements _$PriceDtoCopyWith<$Res> {
  __$PriceDtoCopyWithImpl(this._self, this._then);

  final _PriceDto _self;
  final $Res Function(_PriceDto) _then;

/// Create a copy of PriceDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? amountCents = null,Object? currency = null,}) {
  return _then(_PriceDto(
amountCents: null == amountCents ? _self.amountCents : amountCents // ignore: cast_nullable_to_non_nullable
as int,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$VariantDto {

 String get label; ImageDto get cover;
/// Create a copy of VariantDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VariantDtoCopyWith<VariantDto> get copyWith => _$VariantDtoCopyWithImpl<VariantDto>(this as VariantDto, _$identity);

  /// Serializes this VariantDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as VariantDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VariantDto&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.cover, _this.cover) || other.cover == _this.cover));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as VariantDto;
  return Object.hash(runtimeType,_this.label,_this.cover);
}

@override
String toString() {
  final _this = this as VariantDto;
  return 'VariantDto(label: ${_this.label}, cover: ${_this.cover})';
}


}

/// @nodoc
abstract mixin class $VariantDtoCopyWith<$Res>  {
  factory $VariantDtoCopyWith(VariantDto value, $Res Function(VariantDto) _then) = _$VariantDtoCopyWithImpl;
@useResult
$Res call({
 String label, ImageDto cover
});


$ImageDtoCopyWith<$Res> get cover;

}
/// @nodoc
class _$VariantDtoCopyWithImpl<$Res>
    implements $VariantDtoCopyWith<$Res> {
  _$VariantDtoCopyWithImpl(this._self, this._then);

  final VariantDto _self;
  final $Res Function(VariantDto) _then;

/// Create a copy of VariantDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? label = null,Object? cover = null,}) {
  return _then(VariantDto(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,cover: null == cover ? _self.cover : cover // ignore: cast_nullable_to_non_nullable
as ImageDto,
  ));
}
/// Create a copy of VariantDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ImageDtoCopyWith<$Res> get cover {
  
  return $ImageDtoCopyWith<$Res>(_self.cover, (value) {
    return _then(_self.copyWith(cover: value));
  });
}
}


/// Adds pattern-matching-related methods to [VariantDto].
extension VariantDtoPatterns on VariantDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VariantDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VariantDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VariantDto value)  $default,){
final _that = this;
switch (_that) {
case _VariantDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VariantDto value)?  $default,){
final _that = this;
switch (_that) {
case _VariantDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String label,  ImageDto cover)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VariantDto() when $default != null:
return $default(_that.label,_that.cover);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String label,  ImageDto cover)  $default,) {final _that = this;
switch (_that) {
case _VariantDto():
return $default(_that.label,_that.cover);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String label,  ImageDto cover)?  $default,) {final _that = this;
switch (_that) {
case _VariantDto() when $default != null:
return $default(_that.label,_that.cover);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _VariantDto implements VariantDto {
  const _VariantDto({required this.label, required this.cover});
  factory _VariantDto.fromJson(Map<String, dynamic> json) => _$VariantDtoFromJson(json);

@override final  String label;
@override final  ImageDto cover;

/// Create a copy of VariantDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VariantDtoCopyWith<_VariantDto> get copyWith => __$VariantDtoCopyWithImpl<_VariantDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VariantDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VariantDto&&(identical(other.label, label) || other.label == label)&&(identical(other.cover, cover) || other.cover == cover));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,label,cover);
}

@override
String toString() {
    return 'VariantDto(label: $label, cover: $cover)';
}


}

/// @nodoc
abstract mixin class _$VariantDtoCopyWith<$Res> implements $VariantDtoCopyWith<$Res> {
  factory _$VariantDtoCopyWith(_VariantDto value, $Res Function(_VariantDto) _then) = __$VariantDtoCopyWithImpl;
@override @useResult
$Res call({
 String label, ImageDto cover
});


@override $ImageDtoCopyWith<$Res> get cover;

}
/// @nodoc
class __$VariantDtoCopyWithImpl<$Res>
    implements _$VariantDtoCopyWith<$Res> {
  __$VariantDtoCopyWithImpl(this._self, this._then);

  final _VariantDto _self;
  final $Res Function(_VariantDto) _then;

/// Create a copy of VariantDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? label = null,Object? cover = null,}) {
  return _then(_VariantDto(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,cover: null == cover ? _self.cover : cover // ignore: cast_nullable_to_non_nullable
as ImageDto,
  ));
}

/// Create a copy of VariantDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ImageDtoCopyWith<$Res> get cover {
  
  return $ImageDtoCopyWith<$Res>(_self.cover, (value) {
    return _then(_self.copyWith(cover: value));
  });
}
}


/// @nodoc
mixin _$CastMemberDto {

 int get id; String get name; ImageDto get thumbnail;
/// Create a copy of CastMemberDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CastMemberDtoCopyWith<CastMemberDto> get copyWith => _$CastMemberDtoCopyWithImpl<CastMemberDto>(this as CastMemberDto, _$identity);

  /// Serializes this CastMemberDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CastMemberDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CastMemberDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.thumbnail, _this.thumbnail) || other.thumbnail == _this.thumbnail));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CastMemberDto;
  return Object.hash(runtimeType,_this.id,_this.name,_this.thumbnail);
}

@override
String toString() {
  final _this = this as CastMemberDto;
  return 'CastMemberDto(id: ${_this.id}, name: ${_this.name}, thumbnail: ${_this.thumbnail})';
}


}

/// @nodoc
abstract mixin class $CastMemberDtoCopyWith<$Res>  {
  factory $CastMemberDtoCopyWith(CastMemberDto value, $Res Function(CastMemberDto) _then) = _$CastMemberDtoCopyWithImpl;
@useResult
$Res call({
 int id, String name, ImageDto thumbnail
});


$ImageDtoCopyWith<$Res> get thumbnail;

}
/// @nodoc
class _$CastMemberDtoCopyWithImpl<$Res>
    implements $CastMemberDtoCopyWith<$Res> {
  _$CastMemberDtoCopyWithImpl(this._self, this._then);

  final CastMemberDto _self;
  final $Res Function(CastMemberDto) _then;

/// Create a copy of CastMemberDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? thumbnail = null,}) {
  return _then(CastMemberDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,thumbnail: null == thumbnail ? _self.thumbnail : thumbnail // ignore: cast_nullable_to_non_nullable
as ImageDto,
  ));
}
/// Create a copy of CastMemberDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ImageDtoCopyWith<$Res> get thumbnail {
  
  return $ImageDtoCopyWith<$Res>(_self.thumbnail, (value) {
    return _then(_self.copyWith(thumbnail: value));
  });
}
}


/// Adds pattern-matching-related methods to [CastMemberDto].
extension CastMemberDtoPatterns on CastMemberDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CastMemberDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CastMemberDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CastMemberDto value)  $default,){
final _that = this;
switch (_that) {
case _CastMemberDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CastMemberDto value)?  $default,){
final _that = this;
switch (_that) {
case _CastMemberDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  ImageDto thumbnail)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CastMemberDto() when $default != null:
return $default(_that.id,_that.name,_that.thumbnail);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  ImageDto thumbnail)  $default,) {final _that = this;
switch (_that) {
case _CastMemberDto():
return $default(_that.id,_that.name,_that.thumbnail);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  ImageDto thumbnail)?  $default,) {final _that = this;
switch (_that) {
case _CastMemberDto() when $default != null:
return $default(_that.id,_that.name,_that.thumbnail);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _CastMemberDto implements CastMemberDto {
  const _CastMemberDto({required this.id, required this.name, required this.thumbnail});
  factory _CastMemberDto.fromJson(Map<String, dynamic> json) => _$CastMemberDtoFromJson(json);

@override final  int id;
@override final  String name;
@override final  ImageDto thumbnail;

/// Create a copy of CastMemberDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CastMemberDtoCopyWith<_CastMemberDto> get copyWith => __$CastMemberDtoCopyWithImpl<_CastMemberDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CastMemberDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CastMemberDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.thumbnail, thumbnail) || other.thumbnail == thumbnail));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,thumbnail);
}

@override
String toString() {
    return 'CastMemberDto(id: $id, name: $name, thumbnail: $thumbnail)';
}


}

/// @nodoc
abstract mixin class _$CastMemberDtoCopyWith<$Res> implements $CastMemberDtoCopyWith<$Res> {
  factory _$CastMemberDtoCopyWith(_CastMemberDto value, $Res Function(_CastMemberDto) _then) = __$CastMemberDtoCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, ImageDto thumbnail
});


@override $ImageDtoCopyWith<$Res> get thumbnail;

}
/// @nodoc
class __$CastMemberDtoCopyWithImpl<$Res>
    implements _$CastMemberDtoCopyWith<$Res> {
  __$CastMemberDtoCopyWithImpl(this._self, this._then);

  final _CastMemberDto _self;
  final $Res Function(_CastMemberDto) _then;

/// Create a copy of CastMemberDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? thumbnail = null,}) {
  return _then(_CastMemberDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,thumbnail: null == thumbnail ? _self.thumbnail : thumbnail // ignore: cast_nullable_to_non_nullable
as ImageDto,
  ));
}

/// Create a copy of CastMemberDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ImageDtoCopyWith<$Res> get thumbnail {
  
  return $ImageDtoCopyWith<$Res>(_self.thumbnail, (value) {
    return _then(_self.copyWith(thumbnail: value));
  });
}
}


/// @nodoc
mixin _$FavouriteDto {

 String get kind; String get id; bool get favourite;
/// Create a copy of FavouriteDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FavouriteDtoCopyWith<FavouriteDto> get copyWith => _$FavouriteDtoCopyWithImpl<FavouriteDto>(this as FavouriteDto, _$identity);

  /// Serializes this FavouriteDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FavouriteDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FavouriteDto&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.favourite, _this.favourite) || other.favourite == _this.favourite));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FavouriteDto;
  return Object.hash(runtimeType,_this.kind,_this.id,_this.favourite);
}

@override
String toString() {
  final _this = this as FavouriteDto;
  return 'FavouriteDto(kind: ${_this.kind}, id: ${_this.id}, favourite: ${_this.favourite})';
}


}

/// @nodoc
abstract mixin class $FavouriteDtoCopyWith<$Res>  {
  factory $FavouriteDtoCopyWith(FavouriteDto value, $Res Function(FavouriteDto) _then) = _$FavouriteDtoCopyWithImpl;
@useResult
$Res call({
 String kind, String id, bool favourite
});




}
/// @nodoc
class _$FavouriteDtoCopyWithImpl<$Res>
    implements $FavouriteDtoCopyWith<$Res> {
  _$FavouriteDtoCopyWithImpl(this._self, this._then);

  final FavouriteDto _self;
  final $Res Function(FavouriteDto) _then;

/// Create a copy of FavouriteDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? kind = null,Object? id = null,Object? favourite = null,}) {
  return _then(FavouriteDto(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,favourite: null == favourite ? _self.favourite : favourite // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [FavouriteDto].
extension FavouriteDtoPatterns on FavouriteDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FavouriteDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FavouriteDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FavouriteDto value)  $default,){
final _that = this;
switch (_that) {
case _FavouriteDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FavouriteDto value)?  $default,){
final _that = this;
switch (_that) {
case _FavouriteDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String kind,  String id,  bool favourite)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FavouriteDto() when $default != null:
return $default(_that.kind,_that.id,_that.favourite);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String kind,  String id,  bool favourite)  $default,) {final _that = this;
switch (_that) {
case _FavouriteDto():
return $default(_that.kind,_that.id,_that.favourite);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String kind,  String id,  bool favourite)?  $default,) {final _that = this;
switch (_that) {
case _FavouriteDto() when $default != null:
return $default(_that.kind,_that.id,_that.favourite);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FavouriteDto implements FavouriteDto {
  const _FavouriteDto({required this.kind, required this.id, required this.favourite});
  factory _FavouriteDto.fromJson(Map<String, dynamic> json) => _$FavouriteDtoFromJson(json);

@override final  String kind;
@override final  String id;
@override final  bool favourite;

/// Create a copy of FavouriteDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FavouriteDtoCopyWith<_FavouriteDto> get copyWith => __$FavouriteDtoCopyWithImpl<_FavouriteDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FavouriteDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FavouriteDto&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.id, id) || other.id == id)&&(identical(other.favourite, favourite) || other.favourite == favourite));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,kind,id,favourite);
}

@override
String toString() {
    return 'FavouriteDto(kind: $kind, id: $id, favourite: $favourite)';
}


}

/// @nodoc
abstract mixin class _$FavouriteDtoCopyWith<$Res> implements $FavouriteDtoCopyWith<$Res> {
  factory _$FavouriteDtoCopyWith(_FavouriteDto value, $Res Function(_FavouriteDto) _then) = __$FavouriteDtoCopyWithImpl;
@override @useResult
$Res call({
 String kind, String id, bool favourite
});




}
/// @nodoc
class __$FavouriteDtoCopyWithImpl<$Res>
    implements _$FavouriteDtoCopyWith<$Res> {
  __$FavouriteDtoCopyWithImpl(this._self, this._then);

  final _FavouriteDto _self;
  final $Res Function(_FavouriteDto) _then;

/// Create a copy of FavouriteDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? kind = null,Object? id = null,Object? favourite = null,}) {
  return _then(_FavouriteDto(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,favourite: null == favourite ? _self.favourite : favourite // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
