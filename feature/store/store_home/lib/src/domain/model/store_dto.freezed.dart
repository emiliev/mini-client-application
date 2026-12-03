// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'store_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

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
mixin _$ProductDto {

 int get id; String get title; String get categoryId; int get issueNumber; int get seriesId; int get priceCents;/// Null unless the product is one of the deals.
 int? get dealPriceCents; String get currency; int get stock; ImageDto get cover;
/// Create a copy of ProductDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductDtoCopyWith<ProductDto> get copyWith => _$ProductDtoCopyWithImpl<ProductDto>(this as ProductDto, _$identity);

  /// Serializes this ProductDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ProductDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.categoryId, _this.categoryId) || other.categoryId == _this.categoryId)&&(identical(other.issueNumber, _this.issueNumber) || other.issueNumber == _this.issueNumber)&&(identical(other.seriesId, _this.seriesId) || other.seriesId == _this.seriesId)&&(identical(other.priceCents, _this.priceCents) || other.priceCents == _this.priceCents)&&(identical(other.dealPriceCents, _this.dealPriceCents) || other.dealPriceCents == _this.dealPriceCents)&&(identical(other.currency, _this.currency) || other.currency == _this.currency)&&(identical(other.stock, _this.stock) || other.stock == _this.stock)&&(identical(other.cover, _this.cover) || other.cover == _this.cover));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ProductDto;
  return Object.hash(runtimeType,_this.id,_this.title,_this.categoryId,_this.issueNumber,_this.seriesId,_this.priceCents,_this.dealPriceCents,_this.currency,_this.stock,_this.cover);
}

@override
String toString() {
  final _this = this as ProductDto;
  return 'ProductDto(id: ${_this.id}, title: ${_this.title}, categoryId: ${_this.categoryId}, issueNumber: ${_this.issueNumber}, seriesId: ${_this.seriesId}, priceCents: ${_this.priceCents}, dealPriceCents: ${_this.dealPriceCents}, currency: ${_this.currency}, stock: ${_this.stock}, cover: ${_this.cover})';
}


}

/// @nodoc
abstract mixin class $ProductDtoCopyWith<$Res>  {
  factory $ProductDtoCopyWith(ProductDto value, $Res Function(ProductDto) _then) = _$ProductDtoCopyWithImpl;
@useResult
$Res call({
 int id, String title, String categoryId, int issueNumber, int seriesId, int priceCents, int? dealPriceCents, String currency, int stock, ImageDto cover
});


$ImageDtoCopyWith<$Res> get cover;

}
/// @nodoc
class _$ProductDtoCopyWithImpl<$Res>
    implements $ProductDtoCopyWith<$Res> {
  _$ProductDtoCopyWithImpl(this._self, this._then);

  final ProductDto _self;
  final $Res Function(ProductDto) _then;

/// Create a copy of ProductDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? categoryId = null,Object? issueNumber = null,Object? seriesId = null,Object? priceCents = null,Object? dealPriceCents = freezed,Object? currency = null,Object? stock = null,Object? cover = null,}) {
  return _then(ProductDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,categoryId: null == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String,issueNumber: null == issueNumber ? _self.issueNumber : issueNumber // ignore: cast_nullable_to_non_nullable
as int,seriesId: null == seriesId ? _self.seriesId : seriesId // ignore: cast_nullable_to_non_nullable
as int,priceCents: null == priceCents ? _self.priceCents : priceCents // ignore: cast_nullable_to_non_nullable
as int,dealPriceCents: freezed == dealPriceCents ? _self.dealPriceCents : dealPriceCents // ignore: cast_nullable_to_non_nullable
as int?,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,stock: null == stock ? _self.stock : stock // ignore: cast_nullable_to_non_nullable
as int,cover: null == cover ? _self.cover : cover // ignore: cast_nullable_to_non_nullable
as ImageDto,
  ));
}
/// Create a copy of ProductDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ImageDtoCopyWith<$Res> get cover {
  
  return $ImageDtoCopyWith<$Res>(_self.cover, (value) {
    return _then(_self.copyWith(cover: value));
  });
}
}


/// Adds pattern-matching-related methods to [ProductDto].
extension ProductDtoPatterns on ProductDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductDto value)  $default,){
final _that = this;
switch (_that) {
case _ProductDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductDto value)?  $default,){
final _that = this;
switch (_that) {
case _ProductDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String title,  String categoryId,  int issueNumber,  int seriesId,  int priceCents,  int? dealPriceCents,  String currency,  int stock,  ImageDto cover)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductDto() when $default != null:
return $default(_that.id,_that.title,_that.categoryId,_that.issueNumber,_that.seriesId,_that.priceCents,_that.dealPriceCents,_that.currency,_that.stock,_that.cover);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String title,  String categoryId,  int issueNumber,  int seriesId,  int priceCents,  int? dealPriceCents,  String currency,  int stock,  ImageDto cover)  $default,) {final _that = this;
switch (_that) {
case _ProductDto():
return $default(_that.id,_that.title,_that.categoryId,_that.issueNumber,_that.seriesId,_that.priceCents,_that.dealPriceCents,_that.currency,_that.stock,_that.cover);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String title,  String categoryId,  int issueNumber,  int seriesId,  int priceCents,  int? dealPriceCents,  String currency,  int stock,  ImageDto cover)?  $default,) {final _that = this;
switch (_that) {
case _ProductDto() when $default != null:
return $default(_that.id,_that.title,_that.categoryId,_that.issueNumber,_that.seriesId,_that.priceCents,_that.dealPriceCents,_that.currency,_that.stock,_that.cover);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _ProductDto implements ProductDto {
  const _ProductDto({required this.id, required this.title, required this.categoryId, required this.issueNumber, required this.seriesId, required this.priceCents, required this.dealPriceCents, required this.currency, required this.stock, required this.cover});
  factory _ProductDto.fromJson(Map<String, dynamic> json) => _$ProductDtoFromJson(json);

@override final  int id;
@override final  String title;
@override final  String categoryId;
@override final  int issueNumber;
@override final  int seriesId;
@override final  int priceCents;
/// Null unless the product is one of the deals.
@override final  int? dealPriceCents;
@override final  String currency;
@override final  int stock;
@override final  ImageDto cover;

/// Create a copy of ProductDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductDtoCopyWith<_ProductDto> get copyWith => __$ProductDtoCopyWithImpl<_ProductDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProductDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductDto&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.issueNumber, issueNumber) || other.issueNumber == issueNumber)&&(identical(other.seriesId, seriesId) || other.seriesId == seriesId)&&(identical(other.priceCents, priceCents) || other.priceCents == priceCents)&&(identical(other.dealPriceCents, dealPriceCents) || other.dealPriceCents == dealPriceCents)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.stock, stock) || other.stock == stock)&&(identical(other.cover, cover) || other.cover == cover));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,categoryId,issueNumber,seriesId,priceCents,dealPriceCents,currency,stock,cover);
}

@override
String toString() {
    return 'ProductDto(id: $id, title: $title, categoryId: $categoryId, issueNumber: $issueNumber, seriesId: $seriesId, priceCents: $priceCents, dealPriceCents: $dealPriceCents, currency: $currency, stock: $stock, cover: $cover)';
}


}

/// @nodoc
abstract mixin class _$ProductDtoCopyWith<$Res> implements $ProductDtoCopyWith<$Res> {
  factory _$ProductDtoCopyWith(_ProductDto value, $Res Function(_ProductDto) _then) = __$ProductDtoCopyWithImpl;
@override @useResult
$Res call({
 int id, String title, String categoryId, int issueNumber, int seriesId, int priceCents, int? dealPriceCents, String currency, int stock, ImageDto cover
});


@override $ImageDtoCopyWith<$Res> get cover;

}
/// @nodoc
class __$ProductDtoCopyWithImpl<$Res>
    implements _$ProductDtoCopyWith<$Res> {
  __$ProductDtoCopyWithImpl(this._self, this._then);

  final _ProductDto _self;
  final $Res Function(_ProductDto) _then;

/// Create a copy of ProductDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? categoryId = null,Object? issueNumber = null,Object? seriesId = null,Object? priceCents = null,Object? dealPriceCents = freezed,Object? currency = null,Object? stock = null,Object? cover = null,}) {
  return _then(_ProductDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,categoryId: null == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String,issueNumber: null == issueNumber ? _self.issueNumber : issueNumber // ignore: cast_nullable_to_non_nullable
as int,seriesId: null == seriesId ? _self.seriesId : seriesId // ignore: cast_nullable_to_non_nullable
as int,priceCents: null == priceCents ? _self.priceCents : priceCents // ignore: cast_nullable_to_non_nullable
as int,dealPriceCents: freezed == dealPriceCents ? _self.dealPriceCents : dealPriceCents // ignore: cast_nullable_to_non_nullable
as int?,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,stock: null == stock ? _self.stock : stock // ignore: cast_nullable_to_non_nullable
as int,cover: null == cover ? _self.cover : cover // ignore: cast_nullable_to_non_nullable
as ImageDto,
  ));
}

/// Create a copy of ProductDto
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
mixin _$BannerTargetDto {

/// `comic`, `category` or `search`.
 String get type; int? get comicId; String? get categoryId; String? get query;
/// Create a copy of BannerTargetDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BannerTargetDtoCopyWith<BannerTargetDto> get copyWith => _$BannerTargetDtoCopyWithImpl<BannerTargetDto>(this as BannerTargetDto, _$identity);

  /// Serializes this BannerTargetDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BannerTargetDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BannerTargetDto&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.comicId, _this.comicId) || other.comicId == _this.comicId)&&(identical(other.categoryId, _this.categoryId) || other.categoryId == _this.categoryId)&&(identical(other.query, _this.query) || other.query == _this.query));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BannerTargetDto;
  return Object.hash(runtimeType,_this.type,_this.comicId,_this.categoryId,_this.query);
}

@override
String toString() {
  final _this = this as BannerTargetDto;
  return 'BannerTargetDto(type: ${_this.type}, comicId: ${_this.comicId}, categoryId: ${_this.categoryId}, query: ${_this.query})';
}


}

/// @nodoc
abstract mixin class $BannerTargetDtoCopyWith<$Res>  {
  factory $BannerTargetDtoCopyWith(BannerTargetDto value, $Res Function(BannerTargetDto) _then) = _$BannerTargetDtoCopyWithImpl;
@useResult
$Res call({
 String type, int? comicId, String? categoryId, String? query
});




}
/// @nodoc
class _$BannerTargetDtoCopyWithImpl<$Res>
    implements $BannerTargetDtoCopyWith<$Res> {
  _$BannerTargetDtoCopyWithImpl(this._self, this._then);

  final BannerTargetDto _self;
  final $Res Function(BannerTargetDto) _then;

/// Create a copy of BannerTargetDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? type = null,Object? comicId = freezed,Object? categoryId = freezed,Object? query = freezed,}) {
  return _then(BannerTargetDto(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,comicId: freezed == comicId ? _self.comicId : comicId // ignore: cast_nullable_to_non_nullable
as int?,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,query: freezed == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [BannerTargetDto].
extension BannerTargetDtoPatterns on BannerTargetDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BannerTargetDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BannerTargetDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BannerTargetDto value)  $default,){
final _that = this;
switch (_that) {
case _BannerTargetDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BannerTargetDto value)?  $default,){
final _that = this;
switch (_that) {
case _BannerTargetDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String type,  int? comicId,  String? categoryId,  String? query)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BannerTargetDto() when $default != null:
return $default(_that.type,_that.comicId,_that.categoryId,_that.query);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String type,  int? comicId,  String? categoryId,  String? query)  $default,) {final _that = this;
switch (_that) {
case _BannerTargetDto():
return $default(_that.type,_that.comicId,_that.categoryId,_that.query);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String type,  int? comicId,  String? categoryId,  String? query)?  $default,) {final _that = this;
switch (_that) {
case _BannerTargetDto() when $default != null:
return $default(_that.type,_that.comicId,_that.categoryId,_that.query);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(includeIfNull: false)
class _BannerTargetDto implements BannerTargetDto {
  const _BannerTargetDto({required this.type, this.comicId, this.categoryId, this.query});
  factory _BannerTargetDto.fromJson(Map<String, dynamic> json) => _$BannerTargetDtoFromJson(json);

/// `comic`, `category` or `search`.
@override final  String type;
@override final  int? comicId;
@override final  String? categoryId;
@override final  String? query;

/// Create a copy of BannerTargetDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BannerTargetDtoCopyWith<_BannerTargetDto> get copyWith => __$BannerTargetDtoCopyWithImpl<_BannerTargetDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BannerTargetDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BannerTargetDto&&(identical(other.type, type) || other.type == type)&&(identical(other.comicId, comicId) || other.comicId == comicId)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.query, query) || other.query == query));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,type,comicId,categoryId,query);
}

@override
String toString() {
    return 'BannerTargetDto(type: $type, comicId: $comicId, categoryId: $categoryId, query: $query)';
}


}

/// @nodoc
abstract mixin class _$BannerTargetDtoCopyWith<$Res> implements $BannerTargetDtoCopyWith<$Res> {
  factory _$BannerTargetDtoCopyWith(_BannerTargetDto value, $Res Function(_BannerTargetDto) _then) = __$BannerTargetDtoCopyWithImpl;
@override @useResult
$Res call({
 String type, int? comicId, String? categoryId, String? query
});




}
/// @nodoc
class __$BannerTargetDtoCopyWithImpl<$Res>
    implements _$BannerTargetDtoCopyWith<$Res> {
  __$BannerTargetDtoCopyWithImpl(this._self, this._then);

  final _BannerTargetDto _self;
  final $Res Function(_BannerTargetDto) _then;

/// Create a copy of BannerTargetDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? type = null,Object? comicId = freezed,Object? categoryId = freezed,Object? query = freezed,}) {
  return _then(_BannerTargetDto(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,comicId: freezed == comicId ? _self.comicId : comicId // ignore: cast_nullable_to_non_nullable
as int?,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,query: freezed == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$BannerDto {

 String get id; String get title; String get subtitle; ImageDto get image; BannerTargetDto get target;
/// Create a copy of BannerDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BannerDtoCopyWith<BannerDto> get copyWith => _$BannerDtoCopyWithImpl<BannerDto>(this as BannerDto, _$identity);

  /// Serializes this BannerDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BannerDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BannerDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.subtitle, _this.subtitle) || other.subtitle == _this.subtitle)&&(identical(other.image, _this.image) || other.image == _this.image)&&(identical(other.target, _this.target) || other.target == _this.target));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BannerDto;
  return Object.hash(runtimeType,_this.id,_this.title,_this.subtitle,_this.image,_this.target);
}

@override
String toString() {
  final _this = this as BannerDto;
  return 'BannerDto(id: ${_this.id}, title: ${_this.title}, subtitle: ${_this.subtitle}, image: ${_this.image}, target: ${_this.target})';
}


}

/// @nodoc
abstract mixin class $BannerDtoCopyWith<$Res>  {
  factory $BannerDtoCopyWith(BannerDto value, $Res Function(BannerDto) _then) = _$BannerDtoCopyWithImpl;
@useResult
$Res call({
 String id, String title, String subtitle, ImageDto image, BannerTargetDto target
});


$ImageDtoCopyWith<$Res> get image;$BannerTargetDtoCopyWith<$Res> get target;

}
/// @nodoc
class _$BannerDtoCopyWithImpl<$Res>
    implements $BannerDtoCopyWith<$Res> {
  _$BannerDtoCopyWithImpl(this._self, this._then);

  final BannerDto _self;
  final $Res Function(BannerDto) _then;

/// Create a copy of BannerDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? subtitle = null,Object? image = null,Object? target = null,}) {
  return _then(BannerDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,subtitle: null == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String,image: null == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as ImageDto,target: null == target ? _self.target : target // ignore: cast_nullable_to_non_nullable
as BannerTargetDto,
  ));
}
/// Create a copy of BannerDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ImageDtoCopyWith<$Res> get image {
  
  return $ImageDtoCopyWith<$Res>(_self.image, (value) {
    return _then(_self.copyWith(image: value));
  });
}/// Create a copy of BannerDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BannerTargetDtoCopyWith<$Res> get target {
  
  return $BannerTargetDtoCopyWith<$Res>(_self.target, (value) {
    return _then(_self.copyWith(target: value));
  });
}
}


/// Adds pattern-matching-related methods to [BannerDto].
extension BannerDtoPatterns on BannerDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BannerDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BannerDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BannerDto value)  $default,){
final _that = this;
switch (_that) {
case _BannerDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BannerDto value)?  $default,){
final _that = this;
switch (_that) {
case _BannerDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String subtitle,  ImageDto image,  BannerTargetDto target)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BannerDto() when $default != null:
return $default(_that.id,_that.title,_that.subtitle,_that.image,_that.target);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String subtitle,  ImageDto image,  BannerTargetDto target)  $default,) {final _that = this;
switch (_that) {
case _BannerDto():
return $default(_that.id,_that.title,_that.subtitle,_that.image,_that.target);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String subtitle,  ImageDto image,  BannerTargetDto target)?  $default,) {final _that = this;
switch (_that) {
case _BannerDto() when $default != null:
return $default(_that.id,_that.title,_that.subtitle,_that.image,_that.target);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _BannerDto implements BannerDto {
  const _BannerDto({required this.id, required this.title, required this.subtitle, required this.image, required this.target});
  factory _BannerDto.fromJson(Map<String, dynamic> json) => _$BannerDtoFromJson(json);

@override final  String id;
@override final  String title;
@override final  String subtitle;
@override final  ImageDto image;
@override final  BannerTargetDto target;

/// Create a copy of BannerDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BannerDtoCopyWith<_BannerDto> get copyWith => __$BannerDtoCopyWithImpl<_BannerDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BannerDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BannerDto&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.subtitle, subtitle) || other.subtitle == subtitle)&&(identical(other.image, image) || other.image == image)&&(identical(other.target, target) || other.target == target));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,subtitle,image,target);
}

@override
String toString() {
    return 'BannerDto(id: $id, title: $title, subtitle: $subtitle, image: $image, target: $target)';
}


}

/// @nodoc
abstract mixin class _$BannerDtoCopyWith<$Res> implements $BannerDtoCopyWith<$Res> {
  factory _$BannerDtoCopyWith(_BannerDto value, $Res Function(_BannerDto) _then) = __$BannerDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String subtitle, ImageDto image, BannerTargetDto target
});


@override $ImageDtoCopyWith<$Res> get image;@override $BannerTargetDtoCopyWith<$Res> get target;

}
/// @nodoc
class __$BannerDtoCopyWithImpl<$Res>
    implements _$BannerDtoCopyWith<$Res> {
  __$BannerDtoCopyWithImpl(this._self, this._then);

  final _BannerDto _self;
  final $Res Function(_BannerDto) _then;

/// Create a copy of BannerDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? subtitle = null,Object? image = null,Object? target = null,}) {
  return _then(_BannerDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,subtitle: null == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String,image: null == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as ImageDto,target: null == target ? _self.target : target // ignore: cast_nullable_to_non_nullable
as BannerTargetDto,
  ));
}

/// Create a copy of BannerDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ImageDtoCopyWith<$Res> get image {
  
  return $ImageDtoCopyWith<$Res>(_self.image, (value) {
    return _then(_self.copyWith(image: value));
  });
}/// Create a copy of BannerDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BannerTargetDtoCopyWith<$Res> get target {
  
  return $BannerTargetDtoCopyWith<$Res>(_self.target, (value) {
    return _then(_self.copyWith(target: value));
  });
}
}


/// @nodoc
mixin _$BannersDto {

 List<BannerDto> get banners;
/// Create a copy of BannersDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BannersDtoCopyWith<BannersDto> get copyWith => _$BannersDtoCopyWithImpl<BannersDto>(this as BannersDto, _$identity);

  /// Serializes this BannersDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BannersDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BannersDto&&const DeepCollectionEquality().equals(other.banners, _this.banners));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BannersDto;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.banners));
}

@override
String toString() {
  final _this = this as BannersDto;
  return 'BannersDto(banners: ${_this.banners})';
}


}

/// @nodoc
abstract mixin class $BannersDtoCopyWith<$Res>  {
  factory $BannersDtoCopyWith(BannersDto value, $Res Function(BannersDto) _then) = _$BannersDtoCopyWithImpl;
@useResult
$Res call({
 List<BannerDto> banners
});




}
/// @nodoc
class _$BannersDtoCopyWithImpl<$Res>
    implements $BannersDtoCopyWith<$Res> {
  _$BannersDtoCopyWithImpl(this._self, this._then);

  final BannersDto _self;
  final $Res Function(BannersDto) _then;

/// Create a copy of BannersDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? banners = null,}) {
  return _then(BannersDto(
banners: null == banners ? _self.banners : banners // ignore: cast_nullable_to_non_nullable
as List<BannerDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [BannersDto].
extension BannersDtoPatterns on BannersDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BannersDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BannersDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BannersDto value)  $default,){
final _that = this;
switch (_that) {
case _BannersDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BannersDto value)?  $default,){
final _that = this;
switch (_that) {
case _BannersDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<BannerDto> banners)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BannersDto() when $default != null:
return $default(_that.banners);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<BannerDto> banners)  $default,) {final _that = this;
switch (_that) {
case _BannersDto():
return $default(_that.banners);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<BannerDto> banners)?  $default,) {final _that = this;
switch (_that) {
case _BannersDto() when $default != null:
return $default(_that.banners);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _BannersDto implements BannersDto {
  const _BannersDto({required  List<BannerDto> banners}): _banners = banners;
  factory _BannersDto.fromJson(Map<String, dynamic> json) => _$BannersDtoFromJson(json);

 final  List<BannerDto> _banners;
@override List<BannerDto> get banners {
  if (_banners is EqualUnmodifiableListView) return _banners;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_banners);
}


/// Create a copy of BannersDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BannersDtoCopyWith<_BannersDto> get copyWith => __$BannersDtoCopyWithImpl<_BannersDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BannersDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BannersDto&&const DeepCollectionEquality().equals(other.banners, _banners));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_banners));
}

@override
String toString() {
    return 'BannersDto(banners: $banners)';
}


}

/// @nodoc
abstract mixin class _$BannersDtoCopyWith<$Res> implements $BannersDtoCopyWith<$Res> {
  factory _$BannersDtoCopyWith(_BannersDto value, $Res Function(_BannersDto) _then) = __$BannersDtoCopyWithImpl;
@override @useResult
$Res call({
 List<BannerDto> banners
});




}
/// @nodoc
class __$BannersDtoCopyWithImpl<$Res>
    implements _$BannersDtoCopyWith<$Res> {
  __$BannersDtoCopyWithImpl(this._self, this._then);

  final _BannersDto _self;
  final $Res Function(_BannersDto) _then;

/// Create a copy of BannersDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? banners = null,}) {
  return _then(_BannersDto(
banners: null == banners ? _self._banners : banners // ignore: cast_nullable_to_non_nullable
as List<BannerDto>,
  ));
}


}


/// @nodoc
mixin _$DealDto {

 ProductDto get product; int get originalPriceCents; int get dealPriceCents; int get discountPercent; String get currency;/// An ISO 8601 instant. Kept as text: it round-trips.
 String get endsAt;
/// Create a copy of DealDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DealDtoCopyWith<DealDto> get copyWith => _$DealDtoCopyWithImpl<DealDto>(this as DealDto, _$identity);

  /// Serializes this DealDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DealDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DealDto&&(identical(other.product, _this.product) || other.product == _this.product)&&(identical(other.originalPriceCents, _this.originalPriceCents) || other.originalPriceCents == _this.originalPriceCents)&&(identical(other.dealPriceCents, _this.dealPriceCents) || other.dealPriceCents == _this.dealPriceCents)&&(identical(other.discountPercent, _this.discountPercent) || other.discountPercent == _this.discountPercent)&&(identical(other.currency, _this.currency) || other.currency == _this.currency)&&(identical(other.endsAt, _this.endsAt) || other.endsAt == _this.endsAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DealDto;
  return Object.hash(runtimeType,_this.product,_this.originalPriceCents,_this.dealPriceCents,_this.discountPercent,_this.currency,_this.endsAt);
}

@override
String toString() {
  final _this = this as DealDto;
  return 'DealDto(product: ${_this.product}, originalPriceCents: ${_this.originalPriceCents}, dealPriceCents: ${_this.dealPriceCents}, discountPercent: ${_this.discountPercent}, currency: ${_this.currency}, endsAt: ${_this.endsAt})';
}


}

/// @nodoc
abstract mixin class $DealDtoCopyWith<$Res>  {
  factory $DealDtoCopyWith(DealDto value, $Res Function(DealDto) _then) = _$DealDtoCopyWithImpl;
@useResult
$Res call({
 ProductDto product, int originalPriceCents, int dealPriceCents, int discountPercent, String currency, String endsAt
});


$ProductDtoCopyWith<$Res> get product;

}
/// @nodoc
class _$DealDtoCopyWithImpl<$Res>
    implements $DealDtoCopyWith<$Res> {
  _$DealDtoCopyWithImpl(this._self, this._then);

  final DealDto _self;
  final $Res Function(DealDto) _then;

/// Create a copy of DealDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? product = null,Object? originalPriceCents = null,Object? dealPriceCents = null,Object? discountPercent = null,Object? currency = null,Object? endsAt = null,}) {
  return _then(DealDto(
product: null == product ? _self.product : product // ignore: cast_nullable_to_non_nullable
as ProductDto,originalPriceCents: null == originalPriceCents ? _self.originalPriceCents : originalPriceCents // ignore: cast_nullable_to_non_nullable
as int,dealPriceCents: null == dealPriceCents ? _self.dealPriceCents : dealPriceCents // ignore: cast_nullable_to_non_nullable
as int,discountPercent: null == discountPercent ? _self.discountPercent : discountPercent // ignore: cast_nullable_to_non_nullable
as int,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,endsAt: null == endsAt ? _self.endsAt : endsAt // ignore: cast_nullable_to_non_nullable
as String,
  ));
}
/// Create a copy of DealDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProductDtoCopyWith<$Res> get product {
  
  return $ProductDtoCopyWith<$Res>(_self.product, (value) {
    return _then(_self.copyWith(product: value));
  });
}
}


/// Adds pattern-matching-related methods to [DealDto].
extension DealDtoPatterns on DealDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DealDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DealDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DealDto value)  $default,){
final _that = this;
switch (_that) {
case _DealDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DealDto value)?  $default,){
final _that = this;
switch (_that) {
case _DealDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ProductDto product,  int originalPriceCents,  int dealPriceCents,  int discountPercent,  String currency,  String endsAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DealDto() when $default != null:
return $default(_that.product,_that.originalPriceCents,_that.dealPriceCents,_that.discountPercent,_that.currency,_that.endsAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ProductDto product,  int originalPriceCents,  int dealPriceCents,  int discountPercent,  String currency,  String endsAt)  $default,) {final _that = this;
switch (_that) {
case _DealDto():
return $default(_that.product,_that.originalPriceCents,_that.dealPriceCents,_that.discountPercent,_that.currency,_that.endsAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ProductDto product,  int originalPriceCents,  int dealPriceCents,  int discountPercent,  String currency,  String endsAt)?  $default,) {final _that = this;
switch (_that) {
case _DealDto() when $default != null:
return $default(_that.product,_that.originalPriceCents,_that.dealPriceCents,_that.discountPercent,_that.currency,_that.endsAt);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _DealDto implements DealDto {
  const _DealDto({required this.product, required this.originalPriceCents, required this.dealPriceCents, required this.discountPercent, required this.currency, required this.endsAt});
  factory _DealDto.fromJson(Map<String, dynamic> json) => _$DealDtoFromJson(json);

@override final  ProductDto product;
@override final  int originalPriceCents;
@override final  int dealPriceCents;
@override final  int discountPercent;
@override final  String currency;
/// An ISO 8601 instant. Kept as text: it round-trips.
@override final  String endsAt;

/// Create a copy of DealDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DealDtoCopyWith<_DealDto> get copyWith => __$DealDtoCopyWithImpl<_DealDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DealDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DealDto&&(identical(other.product, product) || other.product == product)&&(identical(other.originalPriceCents, originalPriceCents) || other.originalPriceCents == originalPriceCents)&&(identical(other.dealPriceCents, dealPriceCents) || other.dealPriceCents == dealPriceCents)&&(identical(other.discountPercent, discountPercent) || other.discountPercent == discountPercent)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.endsAt, endsAt) || other.endsAt == endsAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,product,originalPriceCents,dealPriceCents,discountPercent,currency,endsAt);
}

@override
String toString() {
    return 'DealDto(product: $product, originalPriceCents: $originalPriceCents, dealPriceCents: $dealPriceCents, discountPercent: $discountPercent, currency: $currency, endsAt: $endsAt)';
}


}

/// @nodoc
abstract mixin class _$DealDtoCopyWith<$Res> implements $DealDtoCopyWith<$Res> {
  factory _$DealDtoCopyWith(_DealDto value, $Res Function(_DealDto) _then) = __$DealDtoCopyWithImpl;
@override @useResult
$Res call({
 ProductDto product, int originalPriceCents, int dealPriceCents, int discountPercent, String currency, String endsAt
});


@override $ProductDtoCopyWith<$Res> get product;

}
/// @nodoc
class __$DealDtoCopyWithImpl<$Res>
    implements _$DealDtoCopyWith<$Res> {
  __$DealDtoCopyWithImpl(this._self, this._then);

  final _DealDto _self;
  final $Res Function(_DealDto) _then;

/// Create a copy of DealDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? product = null,Object? originalPriceCents = null,Object? dealPriceCents = null,Object? discountPercent = null,Object? currency = null,Object? endsAt = null,}) {
  return _then(_DealDto(
product: null == product ? _self.product : product // ignore: cast_nullable_to_non_nullable
as ProductDto,originalPriceCents: null == originalPriceCents ? _self.originalPriceCents : originalPriceCents // ignore: cast_nullable_to_non_nullable
as int,dealPriceCents: null == dealPriceCents ? _self.dealPriceCents : dealPriceCents // ignore: cast_nullable_to_non_nullable
as int,discountPercent: null == discountPercent ? _self.discountPercent : discountPercent // ignore: cast_nullable_to_non_nullable
as int,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,endsAt: null == endsAt ? _self.endsAt : endsAt // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

/// Create a copy of DealDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProductDtoCopyWith<$Res> get product {
  
  return $ProductDtoCopyWith<$Res>(_self.product, (value) {
    return _then(_self.copyWith(product: value));
  });
}
}


/// @nodoc
mixin _$DealsDto {

 List<DealDto> get deals;
/// Create a copy of DealsDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DealsDtoCopyWith<DealsDto> get copyWith => _$DealsDtoCopyWithImpl<DealsDto>(this as DealsDto, _$identity);

  /// Serializes this DealsDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DealsDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DealsDto&&const DeepCollectionEquality().equals(other.deals, _this.deals));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DealsDto;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.deals));
}

@override
String toString() {
  final _this = this as DealsDto;
  return 'DealsDto(deals: ${_this.deals})';
}


}

/// @nodoc
abstract mixin class $DealsDtoCopyWith<$Res>  {
  factory $DealsDtoCopyWith(DealsDto value, $Res Function(DealsDto) _then) = _$DealsDtoCopyWithImpl;
@useResult
$Res call({
 List<DealDto> deals
});




}
/// @nodoc
class _$DealsDtoCopyWithImpl<$Res>
    implements $DealsDtoCopyWith<$Res> {
  _$DealsDtoCopyWithImpl(this._self, this._then);

  final DealsDto _self;
  final $Res Function(DealsDto) _then;

/// Create a copy of DealsDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? deals = null,}) {
  return _then(DealsDto(
deals: null == deals ? _self.deals : deals // ignore: cast_nullable_to_non_nullable
as List<DealDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [DealsDto].
extension DealsDtoPatterns on DealsDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DealsDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DealsDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DealsDto value)  $default,){
final _that = this;
switch (_that) {
case _DealsDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DealsDto value)?  $default,){
final _that = this;
switch (_that) {
case _DealsDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<DealDto> deals)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DealsDto() when $default != null:
return $default(_that.deals);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<DealDto> deals)  $default,) {final _that = this;
switch (_that) {
case _DealsDto():
return $default(_that.deals);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<DealDto> deals)?  $default,) {final _that = this;
switch (_that) {
case _DealsDto() when $default != null:
return $default(_that.deals);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _DealsDto implements DealsDto {
  const _DealsDto({required  List<DealDto> deals}): _deals = deals;
  factory _DealsDto.fromJson(Map<String, dynamic> json) => _$DealsDtoFromJson(json);

 final  List<DealDto> _deals;
@override List<DealDto> get deals {
  if (_deals is EqualUnmodifiableListView) return _deals;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_deals);
}


/// Create a copy of DealsDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DealsDtoCopyWith<_DealsDto> get copyWith => __$DealsDtoCopyWithImpl<_DealsDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DealsDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DealsDto&&const DeepCollectionEquality().equals(other.deals, _deals));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_deals));
}

@override
String toString() {
    return 'DealsDto(deals: $deals)';
}


}

/// @nodoc
abstract mixin class _$DealsDtoCopyWith<$Res> implements $DealsDtoCopyWith<$Res> {
  factory _$DealsDtoCopyWith(_DealsDto value, $Res Function(_DealsDto) _then) = __$DealsDtoCopyWithImpl;
@override @useResult
$Res call({
 List<DealDto> deals
});




}
/// @nodoc
class __$DealsDtoCopyWithImpl<$Res>
    implements _$DealsDtoCopyWith<$Res> {
  __$DealsDtoCopyWithImpl(this._self, this._then);

  final _DealsDto _self;
  final $Res Function(_DealsDto) _then;

/// Create a copy of DealsDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? deals = null,}) {
  return _then(_DealsDto(
deals: null == deals ? _self._deals : deals // ignore: cast_nullable_to_non_nullable
as List<DealDto>,
  ));
}


}


/// @nodoc
mixin _$CategoryDto {

 String get id; String get name; int get count; ImageDto get image;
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
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CategoryDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.count, _this.count) || other.count == _this.count)&&(identical(other.image, _this.image) || other.image == _this.image));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CategoryDto;
  return Object.hash(runtimeType,_this.id,_this.name,_this.count,_this.image);
}

@override
String toString() {
  final _this = this as CategoryDto;
  return 'CategoryDto(id: ${_this.id}, name: ${_this.name}, count: ${_this.count}, image: ${_this.image})';
}


}

/// @nodoc
abstract mixin class $CategoryDtoCopyWith<$Res>  {
  factory $CategoryDtoCopyWith(CategoryDto value, $Res Function(CategoryDto) _then) = _$CategoryDtoCopyWithImpl;
@useResult
$Res call({
 String id, String name, int count, ImageDto image
});


$ImageDtoCopyWith<$Res> get image;

}
/// @nodoc
class _$CategoryDtoCopyWithImpl<$Res>
    implements $CategoryDtoCopyWith<$Res> {
  _$CategoryDtoCopyWithImpl(this._self, this._then);

  final CategoryDto _self;
  final $Res Function(CategoryDto) _then;

/// Create a copy of CategoryDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? count = null,Object? image = null,}) {
  return _then(CategoryDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,image: null == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as ImageDto,
  ));
}
/// Create a copy of CategoryDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ImageDtoCopyWith<$Res> get image {
  
  return $ImageDtoCopyWith<$Res>(_self.image, (value) {
    return _then(_self.copyWith(image: value));
  });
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  int count,  ImageDto image)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CategoryDto() when $default != null:
return $default(_that.id,_that.name,_that.count,_that.image);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  int count,  ImageDto image)  $default,) {final _that = this;
switch (_that) {
case _CategoryDto():
return $default(_that.id,_that.name,_that.count,_that.image);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  int count,  ImageDto image)?  $default,) {final _that = this;
switch (_that) {
case _CategoryDto() when $default != null:
return $default(_that.id,_that.name,_that.count,_that.image);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _CategoryDto implements CategoryDto {
  const _CategoryDto({required this.id, required this.name, required this.count, required this.image});
  factory _CategoryDto.fromJson(Map<String, dynamic> json) => _$CategoryDtoFromJson(json);

@override final  String id;
@override final  String name;
@override final  int count;
@override final  ImageDto image;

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
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CategoryDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.count, count) || other.count == count)&&(identical(other.image, image) || other.image == image));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,count,image);
}

@override
String toString() {
    return 'CategoryDto(id: $id, name: $name, count: $count, image: $image)';
}


}

/// @nodoc
abstract mixin class _$CategoryDtoCopyWith<$Res> implements $CategoryDtoCopyWith<$Res> {
  factory _$CategoryDtoCopyWith(_CategoryDto value, $Res Function(_CategoryDto) _then) = __$CategoryDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, int count, ImageDto image
});


@override $ImageDtoCopyWith<$Res> get image;

}
/// @nodoc
class __$CategoryDtoCopyWithImpl<$Res>
    implements _$CategoryDtoCopyWith<$Res> {
  __$CategoryDtoCopyWithImpl(this._self, this._then);

  final _CategoryDto _self;
  final $Res Function(_CategoryDto) _then;

/// Create a copy of CategoryDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? count = null,Object? image = null,}) {
  return _then(_CategoryDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,image: null == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as ImageDto,
  ));
}

/// Create a copy of CategoryDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ImageDtoCopyWith<$Res> get image {
  
  return $ImageDtoCopyWith<$Res>(_self.image, (value) {
    return _then(_self.copyWith(image: value));
  });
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
mixin _$FeaturedDto {

 List<ProductDto> get products;
/// Create a copy of FeaturedDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FeaturedDtoCopyWith<FeaturedDto> get copyWith => _$FeaturedDtoCopyWithImpl<FeaturedDto>(this as FeaturedDto, _$identity);

  /// Serializes this FeaturedDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FeaturedDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FeaturedDto&&const DeepCollectionEquality().equals(other.products, _this.products));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FeaturedDto;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.products));
}

@override
String toString() {
  final _this = this as FeaturedDto;
  return 'FeaturedDto(products: ${_this.products})';
}


}

/// @nodoc
abstract mixin class $FeaturedDtoCopyWith<$Res>  {
  factory $FeaturedDtoCopyWith(FeaturedDto value, $Res Function(FeaturedDto) _then) = _$FeaturedDtoCopyWithImpl;
@useResult
$Res call({
 List<ProductDto> products
});




}
/// @nodoc
class _$FeaturedDtoCopyWithImpl<$Res>
    implements $FeaturedDtoCopyWith<$Res> {
  _$FeaturedDtoCopyWithImpl(this._self, this._then);

  final FeaturedDto _self;
  final $Res Function(FeaturedDto) _then;

/// Create a copy of FeaturedDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? products = null,}) {
  return _then(FeaturedDto(
products: null == products ? _self.products : products // ignore: cast_nullable_to_non_nullable
as List<ProductDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [FeaturedDto].
extension FeaturedDtoPatterns on FeaturedDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FeaturedDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FeaturedDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FeaturedDto value)  $default,){
final _that = this;
switch (_that) {
case _FeaturedDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FeaturedDto value)?  $default,){
final _that = this;
switch (_that) {
case _FeaturedDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<ProductDto> products)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FeaturedDto() when $default != null:
return $default(_that.products);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<ProductDto> products)  $default,) {final _that = this;
switch (_that) {
case _FeaturedDto():
return $default(_that.products);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<ProductDto> products)?  $default,) {final _that = this;
switch (_that) {
case _FeaturedDto() when $default != null:
return $default(_that.products);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _FeaturedDto implements FeaturedDto {
  const _FeaturedDto({required  List<ProductDto> products}): _products = products;
  factory _FeaturedDto.fromJson(Map<String, dynamic> json) => _$FeaturedDtoFromJson(json);

 final  List<ProductDto> _products;
@override List<ProductDto> get products {
  if (_products is EqualUnmodifiableListView) return _products;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_products);
}


/// Create a copy of FeaturedDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FeaturedDtoCopyWith<_FeaturedDto> get copyWith => __$FeaturedDtoCopyWithImpl<_FeaturedDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FeaturedDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FeaturedDto&&const DeepCollectionEquality().equals(other.products, _products));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_products));
}

@override
String toString() {
    return 'FeaturedDto(products: $products)';
}


}

/// @nodoc
abstract mixin class _$FeaturedDtoCopyWith<$Res> implements $FeaturedDtoCopyWith<$Res> {
  factory _$FeaturedDtoCopyWith(_FeaturedDto value, $Res Function(_FeaturedDto) _then) = __$FeaturedDtoCopyWithImpl;
@override @useResult
$Res call({
 List<ProductDto> products
});




}
/// @nodoc
class __$FeaturedDtoCopyWithImpl<$Res>
    implements _$FeaturedDtoCopyWith<$Res> {
  __$FeaturedDtoCopyWithImpl(this._self, this._then);

  final _FeaturedDto _self;
  final $Res Function(_FeaturedDto) _then;

/// Create a copy of FeaturedDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? products = null,}) {
  return _then(_FeaturedDto(
products: null == products ? _self._products : products // ignore: cast_nullable_to_non_nullable
as List<ProductDto>,
  ));
}


}


/// @nodoc
mixin _$CartSummaryDto {

 String get currency; int get itemCount; int get totalCents;
/// Create a copy of CartSummaryDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CartSummaryDtoCopyWith<CartSummaryDto> get copyWith => _$CartSummaryDtoCopyWithImpl<CartSummaryDto>(this as CartSummaryDto, _$identity);

  /// Serializes this CartSummaryDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CartSummaryDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CartSummaryDto&&(identical(other.currency, _this.currency) || other.currency == _this.currency)&&(identical(other.itemCount, _this.itemCount) || other.itemCount == _this.itemCount)&&(identical(other.totalCents, _this.totalCents) || other.totalCents == _this.totalCents));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CartSummaryDto;
  return Object.hash(runtimeType,_this.currency,_this.itemCount,_this.totalCents);
}

@override
String toString() {
  final _this = this as CartSummaryDto;
  return 'CartSummaryDto(currency: ${_this.currency}, itemCount: ${_this.itemCount}, totalCents: ${_this.totalCents})';
}


}

/// @nodoc
abstract mixin class $CartSummaryDtoCopyWith<$Res>  {
  factory $CartSummaryDtoCopyWith(CartSummaryDto value, $Res Function(CartSummaryDto) _then) = _$CartSummaryDtoCopyWithImpl;
@useResult
$Res call({
 String currency, int itemCount, int totalCents
});




}
/// @nodoc
class _$CartSummaryDtoCopyWithImpl<$Res>
    implements $CartSummaryDtoCopyWith<$Res> {
  _$CartSummaryDtoCopyWithImpl(this._self, this._then);

  final CartSummaryDto _self;
  final $Res Function(CartSummaryDto) _then;

/// Create a copy of CartSummaryDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? currency = null,Object? itemCount = null,Object? totalCents = null,}) {
  return _then(CartSummaryDto(
currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,itemCount: null == itemCount ? _self.itemCount : itemCount // ignore: cast_nullable_to_non_nullable
as int,totalCents: null == totalCents ? _self.totalCents : totalCents // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [CartSummaryDto].
extension CartSummaryDtoPatterns on CartSummaryDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CartSummaryDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CartSummaryDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CartSummaryDto value)  $default,){
final _that = this;
switch (_that) {
case _CartSummaryDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CartSummaryDto value)?  $default,){
final _that = this;
switch (_that) {
case _CartSummaryDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String currency,  int itemCount,  int totalCents)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CartSummaryDto() when $default != null:
return $default(_that.currency,_that.itemCount,_that.totalCents);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String currency,  int itemCount,  int totalCents)  $default,) {final _that = this;
switch (_that) {
case _CartSummaryDto():
return $default(_that.currency,_that.itemCount,_that.totalCents);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String currency,  int itemCount,  int totalCents)?  $default,) {final _that = this;
switch (_that) {
case _CartSummaryDto() when $default != null:
return $default(_that.currency,_that.itemCount,_that.totalCents);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CartSummaryDto implements CartSummaryDto {
  const _CartSummaryDto({required this.currency, required this.itemCount, required this.totalCents});
  factory _CartSummaryDto.fromJson(Map<String, dynamic> json) => _$CartSummaryDtoFromJson(json);

@override final  String currency;
@override final  int itemCount;
@override final  int totalCents;

/// Create a copy of CartSummaryDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CartSummaryDtoCopyWith<_CartSummaryDto> get copyWith => __$CartSummaryDtoCopyWithImpl<_CartSummaryDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CartSummaryDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CartSummaryDto&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.itemCount, itemCount) || other.itemCount == itemCount)&&(identical(other.totalCents, totalCents) || other.totalCents == totalCents));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,currency,itemCount,totalCents);
}

@override
String toString() {
    return 'CartSummaryDto(currency: $currency, itemCount: $itemCount, totalCents: $totalCents)';
}


}

/// @nodoc
abstract mixin class _$CartSummaryDtoCopyWith<$Res> implements $CartSummaryDtoCopyWith<$Res> {
  factory _$CartSummaryDtoCopyWith(_CartSummaryDto value, $Res Function(_CartSummaryDto) _then) = __$CartSummaryDtoCopyWithImpl;
@override @useResult
$Res call({
 String currency, int itemCount, int totalCents
});




}
/// @nodoc
class __$CartSummaryDtoCopyWithImpl<$Res>
    implements _$CartSummaryDtoCopyWith<$Res> {
  __$CartSummaryDtoCopyWithImpl(this._self, this._then);

  final _CartSummaryDto _self;
  final $Res Function(_CartSummaryDto) _then;

/// Create a copy of CartSummaryDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? currency = null,Object? itemCount = null,Object? totalCents = null,}) {
  return _then(_CartSummaryDto(
currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,itemCount: null == itemCount ? _self.itemCount : itemCount // ignore: cast_nullable_to_non_nullable
as int,totalCents: null == totalCents ? _self.totalCents : totalCents // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
