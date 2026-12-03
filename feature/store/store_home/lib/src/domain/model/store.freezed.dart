// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'store.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Product {

 ComicId get id; String get title; ApiImage get cover;/// The store's list price.
 Money get price;/// What the cart charges when the product is one of the deals.
 Money? get dealPrice;
/// Create a copy of Product
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductCopyWith<Product> get copyWith => _$ProductCopyWithImpl<Product>(this as Product, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Product;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Product&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.cover, _this.cover) || other.cover == _this.cover)&&(identical(other.price, _this.price) || other.price == _this.price)&&(identical(other.dealPrice, _this.dealPrice) || other.dealPrice == _this.dealPrice));
}


@override
int get hashCode {
  final _this = this as Product;
  return Object.hash(runtimeType,_this.id,_this.title,_this.cover,_this.price,_this.dealPrice);
}

@override
String toString() {
  final _this = this as Product;
  return 'Product(id: ${_this.id}, title: ${_this.title}, cover: ${_this.cover}, price: ${_this.price}, dealPrice: ${_this.dealPrice})';
}


}

/// @nodoc
abstract mixin class $ProductCopyWith<$Res>  {
  factory $ProductCopyWith(Product value, $Res Function(Product) _then) = _$ProductCopyWithImpl;
@useResult
$Res call({
 ComicId id, String title, ApiImage cover, Money price, Money? dealPrice
});




}
/// @nodoc
class _$ProductCopyWithImpl<$Res>
    implements $ProductCopyWith<$Res> {
  _$ProductCopyWithImpl(this._self, this._then);

  final Product _self;
  final $Res Function(Product) _then;

/// Create a copy of Product
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? cover = null,Object? price = null,Object? dealPrice = freezed,}) {
  return _then(Product(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as ComicId,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,cover: null == cover ? _self.cover : cover // ignore: cast_nullable_to_non_nullable
as ApiImage,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as Money,dealPrice: freezed == dealPrice ? _self.dealPrice : dealPrice // ignore: cast_nullable_to_non_nullable
as Money?,
  ));
}

}


/// Adds pattern-matching-related methods to [Product].
extension ProductPatterns on Product {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Product value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Product() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Product value)  $default,){
final _that = this;
switch (_that) {
case _Product():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Product value)?  $default,){
final _that = this;
switch (_that) {
case _Product() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ComicId id,  String title,  ApiImage cover,  Money price,  Money? dealPrice)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Product() when $default != null:
return $default(_that.id,_that.title,_that.cover,_that.price,_that.dealPrice);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ComicId id,  String title,  ApiImage cover,  Money price,  Money? dealPrice)  $default,) {final _that = this;
switch (_that) {
case _Product():
return $default(_that.id,_that.title,_that.cover,_that.price,_that.dealPrice);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ComicId id,  String title,  ApiImage cover,  Money price,  Money? dealPrice)?  $default,) {final _that = this;
switch (_that) {
case _Product() when $default != null:
return $default(_that.id,_that.title,_that.cover,_that.price,_that.dealPrice);case _:
  return null;

}
}

}

/// @nodoc


class _Product implements Product {
  const _Product({required this.id, required this.title, required this.cover, required this.price, this.dealPrice});
  

@override final  ComicId id;
@override final  String title;
@override final  ApiImage cover;
/// The store's list price.
@override final  Money price;
/// What the cart charges when the product is one of the deals.
@override final  Money? dealPrice;

/// Create a copy of Product
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductCopyWith<_Product> get copyWith => __$ProductCopyWithImpl<_Product>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Product&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.cover, cover) || other.cover == cover)&&(identical(other.price, price) || other.price == price)&&(identical(other.dealPrice, dealPrice) || other.dealPrice == dealPrice));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,title,cover,price,dealPrice);
}

@override
String toString() {
    return 'Product(id: $id, title: $title, cover: $cover, price: $price, dealPrice: $dealPrice)';
}


}

/// @nodoc
abstract mixin class _$ProductCopyWith<$Res> implements $ProductCopyWith<$Res> {
  factory _$ProductCopyWith(_Product value, $Res Function(_Product) _then) = __$ProductCopyWithImpl;
@override @useResult
$Res call({
 ComicId id, String title, ApiImage cover, Money price, Money? dealPrice
});




}
/// @nodoc
class __$ProductCopyWithImpl<$Res>
    implements _$ProductCopyWith<$Res> {
  __$ProductCopyWithImpl(this._self, this._then);

  final _Product _self;
  final $Res Function(_Product) _then;

/// Create a copy of Product
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? cover = null,Object? price = null,Object? dealPrice = freezed,}) {
  return _then(_Product(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as ComicId,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,cover: null == cover ? _self.cover : cover // ignore: cast_nullable_to_non_nullable
as ApiImage,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as Money,dealPrice: freezed == dealPrice ? _self.dealPrice : dealPrice // ignore: cast_nullable_to_non_nullable
as Money?,
  ));
}


}

/// @nodoc
mixin _$Deal {

 Product get product; Money get originalPrice; Money get dealPrice; int get discountPercent;/// The instant the deal ends, in UTC.
 DateTime get endsAt;
/// Create a copy of Deal
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DealCopyWith<Deal> get copyWith => _$DealCopyWithImpl<Deal>(this as Deal, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Deal;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Deal&&(identical(other.product, _this.product) || other.product == _this.product)&&(identical(other.originalPrice, _this.originalPrice) || other.originalPrice == _this.originalPrice)&&(identical(other.dealPrice, _this.dealPrice) || other.dealPrice == _this.dealPrice)&&(identical(other.discountPercent, _this.discountPercent) || other.discountPercent == _this.discountPercent)&&(identical(other.endsAt, _this.endsAt) || other.endsAt == _this.endsAt));
}


@override
int get hashCode {
  final _this = this as Deal;
  return Object.hash(runtimeType,_this.product,_this.originalPrice,_this.dealPrice,_this.discountPercent,_this.endsAt);
}

@override
String toString() {
  final _this = this as Deal;
  return 'Deal(product: ${_this.product}, originalPrice: ${_this.originalPrice}, dealPrice: ${_this.dealPrice}, discountPercent: ${_this.discountPercent}, endsAt: ${_this.endsAt})';
}


}

/// @nodoc
abstract mixin class $DealCopyWith<$Res>  {
  factory $DealCopyWith(Deal value, $Res Function(Deal) _then) = _$DealCopyWithImpl;
@useResult
$Res call({
 Product product, Money originalPrice, Money dealPrice, int discountPercent, DateTime endsAt
});


$ProductCopyWith<$Res> get product;

}
/// @nodoc
class _$DealCopyWithImpl<$Res>
    implements $DealCopyWith<$Res> {
  _$DealCopyWithImpl(this._self, this._then);

  final Deal _self;
  final $Res Function(Deal) _then;

/// Create a copy of Deal
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? product = null,Object? originalPrice = null,Object? dealPrice = null,Object? discountPercent = null,Object? endsAt = null,}) {
  return _then(Deal(
product: null == product ? _self.product : product // ignore: cast_nullable_to_non_nullable
as Product,originalPrice: null == originalPrice ? _self.originalPrice : originalPrice // ignore: cast_nullable_to_non_nullable
as Money,dealPrice: null == dealPrice ? _self.dealPrice : dealPrice // ignore: cast_nullable_to_non_nullable
as Money,discountPercent: null == discountPercent ? _self.discountPercent : discountPercent // ignore: cast_nullable_to_non_nullable
as int,endsAt: null == endsAt ? _self.endsAt : endsAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}
/// Create a copy of Deal
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProductCopyWith<$Res> get product {
  
  return $ProductCopyWith<$Res>(_self.product, (value) {
    return _then(_self.copyWith(product: value));
  });
}
}


/// Adds pattern-matching-related methods to [Deal].
extension DealPatterns on Deal {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Deal value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Deal() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Deal value)  $default,){
final _that = this;
switch (_that) {
case _Deal():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Deal value)?  $default,){
final _that = this;
switch (_that) {
case _Deal() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Product product,  Money originalPrice,  Money dealPrice,  int discountPercent,  DateTime endsAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Deal() when $default != null:
return $default(_that.product,_that.originalPrice,_that.dealPrice,_that.discountPercent,_that.endsAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Product product,  Money originalPrice,  Money dealPrice,  int discountPercent,  DateTime endsAt)  $default,) {final _that = this;
switch (_that) {
case _Deal():
return $default(_that.product,_that.originalPrice,_that.dealPrice,_that.discountPercent,_that.endsAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Product product,  Money originalPrice,  Money dealPrice,  int discountPercent,  DateTime endsAt)?  $default,) {final _that = this;
switch (_that) {
case _Deal() when $default != null:
return $default(_that.product,_that.originalPrice,_that.dealPrice,_that.discountPercent,_that.endsAt);case _:
  return null;

}
}

}

/// @nodoc


class _Deal extends Deal {
  const _Deal({required this.product, required this.originalPrice, required this.dealPrice, required this.discountPercent, required this.endsAt}): super._();
  

@override final  Product product;
@override final  Money originalPrice;
@override final  Money dealPrice;
@override final  int discountPercent;
/// The instant the deal ends, in UTC.
@override final  DateTime endsAt;

/// Create a copy of Deal
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DealCopyWith<_Deal> get copyWith => __$DealCopyWithImpl<_Deal>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Deal&&(identical(other.product, product) || other.product == product)&&(identical(other.originalPrice, originalPrice) || other.originalPrice == originalPrice)&&(identical(other.dealPrice, dealPrice) || other.dealPrice == dealPrice)&&(identical(other.discountPercent, discountPercent) || other.discountPercent == discountPercent)&&(identical(other.endsAt, endsAt) || other.endsAt == endsAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,product,originalPrice,dealPrice,discountPercent,endsAt);
}

@override
String toString() {
    return 'Deal(product: $product, originalPrice: $originalPrice, dealPrice: $dealPrice, discountPercent: $discountPercent, endsAt: $endsAt)';
}


}

/// @nodoc
abstract mixin class _$DealCopyWith<$Res> implements $DealCopyWith<$Res> {
  factory _$DealCopyWith(_Deal value, $Res Function(_Deal) _then) = __$DealCopyWithImpl;
@override @useResult
$Res call({
 Product product, Money originalPrice, Money dealPrice, int discountPercent, DateTime endsAt
});


@override $ProductCopyWith<$Res> get product;

}
/// @nodoc
class __$DealCopyWithImpl<$Res>
    implements _$DealCopyWith<$Res> {
  __$DealCopyWithImpl(this._self, this._then);

  final _Deal _self;
  final $Res Function(_Deal) _then;

/// Create a copy of Deal
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? product = null,Object? originalPrice = null,Object? dealPrice = null,Object? discountPercent = null,Object? endsAt = null,}) {
  return _then(_Deal(
product: null == product ? _self.product : product // ignore: cast_nullable_to_non_nullable
as Product,originalPrice: null == originalPrice ? _self.originalPrice : originalPrice // ignore: cast_nullable_to_non_nullable
as Money,dealPrice: null == dealPrice ? _self.dealPrice : dealPrice // ignore: cast_nullable_to_non_nullable
as Money,discountPercent: null == discountPercent ? _self.discountPercent : discountPercent // ignore: cast_nullable_to_non_nullable
as int,endsAt: null == endsAt ? _self.endsAt : endsAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

/// Create a copy of Deal
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProductCopyWith<$Res> get product {
  
  return $ProductCopyWith<$Res>(_self.product, (value) {
    return _then(_self.copyWith(product: value));
  });
}
}

/// @nodoc
mixin _$StoreBanner {

 String get id; String get title; String get subtitle; ApiImage get image; BannerTarget get target;
/// Create a copy of StoreBanner
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StoreBannerCopyWith<StoreBanner> get copyWith => _$StoreBannerCopyWithImpl<StoreBanner>(this as StoreBanner, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as StoreBanner;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StoreBanner&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.subtitle, _this.subtitle) || other.subtitle == _this.subtitle)&&(identical(other.image, _this.image) || other.image == _this.image)&&(identical(other.target, _this.target) || other.target == _this.target));
}


@override
int get hashCode {
  final _this = this as StoreBanner;
  return Object.hash(runtimeType,_this.id,_this.title,_this.subtitle,_this.image,_this.target);
}

@override
String toString() {
  final _this = this as StoreBanner;
  return 'StoreBanner(id: ${_this.id}, title: ${_this.title}, subtitle: ${_this.subtitle}, image: ${_this.image}, target: ${_this.target})';
}


}

/// @nodoc
abstract mixin class $StoreBannerCopyWith<$Res>  {
  factory $StoreBannerCopyWith(StoreBanner value, $Res Function(StoreBanner) _then) = _$StoreBannerCopyWithImpl;
@useResult
$Res call({
 String id, String title, String subtitle, ApiImage image, BannerTarget target
});


$BannerTargetCopyWith<$Res> get target;

}
/// @nodoc
class _$StoreBannerCopyWithImpl<$Res>
    implements $StoreBannerCopyWith<$Res> {
  _$StoreBannerCopyWithImpl(this._self, this._then);

  final StoreBanner _self;
  final $Res Function(StoreBanner) _then;

/// Create a copy of StoreBanner
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? subtitle = null,Object? image = null,Object? target = null,}) {
  return _then(StoreBanner(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,subtitle: null == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String,image: null == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as ApiImage,target: null == target ? _self.target : target // ignore: cast_nullable_to_non_nullable
as BannerTarget,
  ));
}
/// Create a copy of StoreBanner
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BannerTargetCopyWith<$Res> get target {
  
  return $BannerTargetCopyWith<$Res>(_self.target, (value) {
    return _then(_self.copyWith(target: value));
  });
}
}


/// Adds pattern-matching-related methods to [StoreBanner].
extension StoreBannerPatterns on StoreBanner {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StoreBanner value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StoreBanner() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StoreBanner value)  $default,){
final _that = this;
switch (_that) {
case _StoreBanner():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StoreBanner value)?  $default,){
final _that = this;
switch (_that) {
case _StoreBanner() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String subtitle,  ApiImage image,  BannerTarget target)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StoreBanner() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String subtitle,  ApiImage image,  BannerTarget target)  $default,) {final _that = this;
switch (_that) {
case _StoreBanner():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String subtitle,  ApiImage image,  BannerTarget target)?  $default,) {final _that = this;
switch (_that) {
case _StoreBanner() when $default != null:
return $default(_that.id,_that.title,_that.subtitle,_that.image,_that.target);case _:
  return null;

}
}

}

/// @nodoc


class _StoreBanner implements StoreBanner {
  const _StoreBanner({required this.id, required this.title, required this.subtitle, required this.image, required this.target});
  

@override final  String id;
@override final  String title;
@override final  String subtitle;
@override final  ApiImage image;
@override final  BannerTarget target;

/// Create a copy of StoreBanner
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StoreBannerCopyWith<_StoreBanner> get copyWith => __$StoreBannerCopyWithImpl<_StoreBanner>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StoreBanner&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.subtitle, subtitle) || other.subtitle == subtitle)&&(identical(other.image, image) || other.image == image)&&(identical(other.target, target) || other.target == target));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,title,subtitle,image,target);
}

@override
String toString() {
    return 'StoreBanner(id: $id, title: $title, subtitle: $subtitle, image: $image, target: $target)';
}


}

/// @nodoc
abstract mixin class _$StoreBannerCopyWith<$Res> implements $StoreBannerCopyWith<$Res> {
  factory _$StoreBannerCopyWith(_StoreBanner value, $Res Function(_StoreBanner) _then) = __$StoreBannerCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String subtitle, ApiImage image, BannerTarget target
});


@override $BannerTargetCopyWith<$Res> get target;

}
/// @nodoc
class __$StoreBannerCopyWithImpl<$Res>
    implements _$StoreBannerCopyWith<$Res> {
  __$StoreBannerCopyWithImpl(this._self, this._then);

  final _StoreBanner _self;
  final $Res Function(_StoreBanner) _then;

/// Create a copy of StoreBanner
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? subtitle = null,Object? image = null,Object? target = null,}) {
  return _then(_StoreBanner(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,subtitle: null == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String,image: null == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as ApiImage,target: null == target ? _self.target : target // ignore: cast_nullable_to_non_nullable
as BannerTarget,
  ));
}

/// Create a copy of StoreBanner
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BannerTargetCopyWith<$Res> get target {
  
  return $BannerTargetCopyWith<$Res>(_self.target, (value) {
    return _then(_self.copyWith(target: value));
  });
}
}

/// @nodoc
mixin _$BannerTarget {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BannerTarget);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'BannerTarget()';
}


}

/// @nodoc
class $BannerTargetCopyWith<$Res>  {
$BannerTargetCopyWith(BannerTarget _, $Res Function(BannerTarget) __);
}


/// Adds pattern-matching-related methods to [BannerTarget].
extension BannerTargetPatterns on BannerTarget {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ComicTarget value)?  comic,TResult Function( CategoryTarget value)?  category,TResult Function( SearchTarget value)?  search,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ComicTarget() when comic != null:
return comic(_that);case CategoryTarget() when category != null:
return category(_that);case SearchTarget() when search != null:
return search(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ComicTarget value)  comic,required TResult Function( CategoryTarget value)  category,required TResult Function( SearchTarget value)  search,}){
final _that = this;
switch (_that) {
case ComicTarget():
return comic(_that);case CategoryTarget():
return category(_that);case SearchTarget():
return search(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ComicTarget value)?  comic,TResult? Function( CategoryTarget value)?  category,TResult? Function( SearchTarget value)?  search,}){
final _that = this;
switch (_that) {
case ComicTarget() when comic != null:
return comic(_that);case CategoryTarget() when category != null:
return category(_that);case SearchTarget() when search != null:
return search(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( ComicId id)?  comic,TResult Function( CategoryId id)?  category,TResult Function( String query)?  search,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ComicTarget() when comic != null:
return comic(_that.id);case CategoryTarget() when category != null:
return category(_that.id);case SearchTarget() when search != null:
return search(_that.query);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( ComicId id)  comic,required TResult Function( CategoryId id)  category,required TResult Function( String query)  search,}) {final _that = this;
switch (_that) {
case ComicTarget():
return comic(_that.id);case CategoryTarget():
return category(_that.id);case SearchTarget():
return search(_that.query);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( ComicId id)?  comic,TResult? Function( CategoryId id)?  category,TResult? Function( String query)?  search,}) {final _that = this;
switch (_that) {
case ComicTarget() when comic != null:
return comic(_that.id);case CategoryTarget() when category != null:
return category(_that.id);case SearchTarget() when search != null:
return search(_that.query);case _:
  return null;

}
}

}

/// @nodoc


class ComicTarget implements BannerTarget {
  const ComicTarget(this.id);
  

 final  ComicId id;

/// Create a copy of BannerTarget
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ComicTargetCopyWith<ComicTarget> get copyWith => _$ComicTargetCopyWithImpl<ComicTarget>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ComicTarget&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id);
}

@override
String toString() {
    return 'BannerTarget.comic(id: $id)';
}


}

/// @nodoc
abstract mixin class $ComicTargetCopyWith<$Res> implements $BannerTargetCopyWith<$Res> {
  factory $ComicTargetCopyWith(ComicTarget value, $Res Function(ComicTarget) _then) = _$ComicTargetCopyWithImpl;
@useResult
$Res call({
 ComicId id
});




}
/// @nodoc
class _$ComicTargetCopyWithImpl<$Res>
    implements $ComicTargetCopyWith<$Res> {
  _$ComicTargetCopyWithImpl(this._self, this._then);

  final ComicTarget _self;
  final $Res Function(ComicTarget) _then;

/// Create a copy of BannerTarget
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(ComicTarget(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as ComicId,
  ));
}


}

/// @nodoc


class CategoryTarget implements BannerTarget {
  const CategoryTarget(this.id);
  

 final  CategoryId id;

/// Create a copy of BannerTarget
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CategoryTargetCopyWith<CategoryTarget> get copyWith => _$CategoryTargetCopyWithImpl<CategoryTarget>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CategoryTarget&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id);
}

@override
String toString() {
    return 'BannerTarget.category(id: $id)';
}


}

/// @nodoc
abstract mixin class $CategoryTargetCopyWith<$Res> implements $BannerTargetCopyWith<$Res> {
  factory $CategoryTargetCopyWith(CategoryTarget value, $Res Function(CategoryTarget) _then) = _$CategoryTargetCopyWithImpl;
@useResult
$Res call({
 CategoryId id
});




}
/// @nodoc
class _$CategoryTargetCopyWithImpl<$Res>
    implements $CategoryTargetCopyWith<$Res> {
  _$CategoryTargetCopyWithImpl(this._self, this._then);

  final CategoryTarget _self;
  final $Res Function(CategoryTarget) _then;

/// Create a copy of BannerTarget
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(CategoryTarget(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as CategoryId,
  ));
}


}

/// @nodoc


class SearchTarget implements BannerTarget {
  const SearchTarget(this.query);
  

 final  String query;

/// Create a copy of BannerTarget
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SearchTargetCopyWith<SearchTarget> get copyWith => _$SearchTargetCopyWithImpl<SearchTarget>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchTarget&&(identical(other.query, query) || other.query == query));
}


@override
int get hashCode {
    return Object.hash(runtimeType,query);
}

@override
String toString() {
    return 'BannerTarget.search(query: $query)';
}


}

/// @nodoc
abstract mixin class $SearchTargetCopyWith<$Res> implements $BannerTargetCopyWith<$Res> {
  factory $SearchTargetCopyWith(SearchTarget value, $Res Function(SearchTarget) _then) = _$SearchTargetCopyWithImpl;
@useResult
$Res call({
 String query
});




}
/// @nodoc
class _$SearchTargetCopyWithImpl<$Res>
    implements $SearchTargetCopyWith<$Res> {
  _$SearchTargetCopyWithImpl(this._self, this._then);

  final SearchTarget _self;
  final $Res Function(SearchTarget) _then;

/// Create a copy of BannerTarget
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? query = null,}) {
  return _then(SearchTarget(
null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$StoreCategory {

 CategoryId get id; String get name;/// How many products it has.
 int get count; ApiImage get image;
/// Create a copy of StoreCategory
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StoreCategoryCopyWith<StoreCategory> get copyWith => _$StoreCategoryCopyWithImpl<StoreCategory>(this as StoreCategory, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as StoreCategory;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StoreCategory&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.count, _this.count) || other.count == _this.count)&&(identical(other.image, _this.image) || other.image == _this.image));
}


@override
int get hashCode {
  final _this = this as StoreCategory;
  return Object.hash(runtimeType,_this.id,_this.name,_this.count,_this.image);
}

@override
String toString() {
  final _this = this as StoreCategory;
  return 'StoreCategory(id: ${_this.id}, name: ${_this.name}, count: ${_this.count}, image: ${_this.image})';
}


}

/// @nodoc
abstract mixin class $StoreCategoryCopyWith<$Res>  {
  factory $StoreCategoryCopyWith(StoreCategory value, $Res Function(StoreCategory) _then) = _$StoreCategoryCopyWithImpl;
@useResult
$Res call({
 CategoryId id, String name, int count, ApiImage image
});




}
/// @nodoc
class _$StoreCategoryCopyWithImpl<$Res>
    implements $StoreCategoryCopyWith<$Res> {
  _$StoreCategoryCopyWithImpl(this._self, this._then);

  final StoreCategory _self;
  final $Res Function(StoreCategory) _then;

/// Create a copy of StoreCategory
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? count = null,Object? image = null,}) {
  return _then(StoreCategory(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as CategoryId,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,image: null == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as ApiImage,
  ));
}

}


/// Adds pattern-matching-related methods to [StoreCategory].
extension StoreCategoryPatterns on StoreCategory {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StoreCategory value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StoreCategory() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StoreCategory value)  $default,){
final _that = this;
switch (_that) {
case _StoreCategory():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StoreCategory value)?  $default,){
final _that = this;
switch (_that) {
case _StoreCategory() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CategoryId id,  String name,  int count,  ApiImage image)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StoreCategory() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CategoryId id,  String name,  int count,  ApiImage image)  $default,) {final _that = this;
switch (_that) {
case _StoreCategory():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CategoryId id,  String name,  int count,  ApiImage image)?  $default,) {final _that = this;
switch (_that) {
case _StoreCategory() when $default != null:
return $default(_that.id,_that.name,_that.count,_that.image);case _:
  return null;

}
}

}

/// @nodoc


class _StoreCategory implements StoreCategory {
  const _StoreCategory({required this.id, required this.name, required this.count, required this.image});
  

@override final  CategoryId id;
@override final  String name;
/// How many products it has.
@override final  int count;
@override final  ApiImage image;

/// Create a copy of StoreCategory
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StoreCategoryCopyWith<_StoreCategory> get copyWith => __$StoreCategoryCopyWithImpl<_StoreCategory>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StoreCategory&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.count, count) || other.count == count)&&(identical(other.image, image) || other.image == image));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,name,count,image);
}

@override
String toString() {
    return 'StoreCategory(id: $id, name: $name, count: $count, image: $image)';
}


}

/// @nodoc
abstract mixin class _$StoreCategoryCopyWith<$Res> implements $StoreCategoryCopyWith<$Res> {
  factory _$StoreCategoryCopyWith(_StoreCategory value, $Res Function(_StoreCategory) _then) = __$StoreCategoryCopyWithImpl;
@override @useResult
$Res call({
 CategoryId id, String name, int count, ApiImage image
});




}
/// @nodoc
class __$StoreCategoryCopyWithImpl<$Res>
    implements _$StoreCategoryCopyWith<$Res> {
  __$StoreCategoryCopyWithImpl(this._self, this._then);

  final _StoreCategory _self;
  final $Res Function(_StoreCategory) _then;

/// Create a copy of StoreCategory
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? count = null,Object? image = null,}) {
  return _then(_StoreCategory(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as CategoryId,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,image: null == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as ApiImage,
  ));
}


}

/// @nodoc
mixin _$CartSummary {

 int get itemCount; Money get total;
/// Create a copy of CartSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CartSummaryCopyWith<CartSummary> get copyWith => _$CartSummaryCopyWithImpl<CartSummary>(this as CartSummary, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CartSummary;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CartSummary&&(identical(other.itemCount, _this.itemCount) || other.itemCount == _this.itemCount)&&(identical(other.total, _this.total) || other.total == _this.total));
}


@override
int get hashCode {
  final _this = this as CartSummary;
  return Object.hash(runtimeType,_this.itemCount,_this.total);
}

@override
String toString() {
  final _this = this as CartSummary;
  return 'CartSummary(itemCount: ${_this.itemCount}, total: ${_this.total})';
}


}

/// @nodoc
abstract mixin class $CartSummaryCopyWith<$Res>  {
  factory $CartSummaryCopyWith(CartSummary value, $Res Function(CartSummary) _then) = _$CartSummaryCopyWithImpl;
@useResult
$Res call({
 int itemCount, Money total
});




}
/// @nodoc
class _$CartSummaryCopyWithImpl<$Res>
    implements $CartSummaryCopyWith<$Res> {
  _$CartSummaryCopyWithImpl(this._self, this._then);

  final CartSummary _self;
  final $Res Function(CartSummary) _then;

/// Create a copy of CartSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? itemCount = null,Object? total = null,}) {
  return _then(CartSummary(
itemCount: null == itemCount ? _self.itemCount : itemCount // ignore: cast_nullable_to_non_nullable
as int,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as Money,
  ));
}

}


/// Adds pattern-matching-related methods to [CartSummary].
extension CartSummaryPatterns on CartSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CartSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CartSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CartSummary value)  $default,){
final _that = this;
switch (_that) {
case _CartSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CartSummary value)?  $default,){
final _that = this;
switch (_that) {
case _CartSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int itemCount,  Money total)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CartSummary() when $default != null:
return $default(_that.itemCount,_that.total);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int itemCount,  Money total)  $default,) {final _that = this;
switch (_that) {
case _CartSummary():
return $default(_that.itemCount,_that.total);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int itemCount,  Money total)?  $default,) {final _that = this;
switch (_that) {
case _CartSummary() when $default != null:
return $default(_that.itemCount,_that.total);case _:
  return null;

}
}

}

/// @nodoc


class _CartSummary implements CartSummary {
  const _CartSummary({required this.itemCount, required this.total});
  

@override final  int itemCount;
@override final  Money total;

/// Create a copy of CartSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CartSummaryCopyWith<_CartSummary> get copyWith => __$CartSummaryCopyWithImpl<_CartSummary>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CartSummary&&(identical(other.itemCount, itemCount) || other.itemCount == itemCount)&&(identical(other.total, total) || other.total == total));
}


@override
int get hashCode {
    return Object.hash(runtimeType,itemCount,total);
}

@override
String toString() {
    return 'CartSummary(itemCount: $itemCount, total: $total)';
}


}

/// @nodoc
abstract mixin class _$CartSummaryCopyWith<$Res> implements $CartSummaryCopyWith<$Res> {
  factory _$CartSummaryCopyWith(_CartSummary value, $Res Function(_CartSummary) _then) = __$CartSummaryCopyWithImpl;
@override @useResult
$Res call({
 int itemCount, Money total
});




}
/// @nodoc
class __$CartSummaryCopyWithImpl<$Res>
    implements _$CartSummaryCopyWith<$Res> {
  __$CartSummaryCopyWithImpl(this._self, this._then);

  final _CartSummary _self;
  final $Res Function(_CartSummary) _then;

/// Create a copy of CartSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? itemCount = null,Object? total = null,}) {
  return _then(_CartSummary(
itemCount: null == itemCount ? _self.itemCount : itemCount // ignore: cast_nullable_to_non_nullable
as int,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as Money,
  ));
}


}

// dart format on
