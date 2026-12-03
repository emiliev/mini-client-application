// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'store_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ImageDto _$ImageDtoFromJson(Map<String, dynamic> json) =>
    _ImageDto(path: json['path'] as String, variant: json['variant'] as String);

Map<String, dynamic> _$ImageDtoToJson(_ImageDto instance) => <String, dynamic>{
  'path': instance.path,
  'variant': instance.variant,
};

_ProductDto _$ProductDtoFromJson(Map<String, dynamic> json) => _ProductDto(
  id: (json['id'] as num).toInt(),
  title: json['title'] as String,
  categoryId: json['categoryId'] as String,
  issueNumber: (json['issueNumber'] as num).toInt(),
  seriesId: (json['seriesId'] as num).toInt(),
  priceCents: (json['priceCents'] as num).toInt(),
  dealPriceCents: (json['dealPriceCents'] as num?)?.toInt(),
  currency: json['currency'] as String,
  stock: (json['stock'] as num).toInt(),
  cover: ImageDto.fromJson(json['cover'] as Map<String, dynamic>),
);

Map<String, dynamic> _$ProductDtoToJson(_ProductDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'categoryId': instance.categoryId,
      'issueNumber': instance.issueNumber,
      'seriesId': instance.seriesId,
      'priceCents': instance.priceCents,
      'dealPriceCents': instance.dealPriceCents,
      'currency': instance.currency,
      'stock': instance.stock,
      'cover': instance.cover.toJson(),
    };

_BannerTargetDto _$BannerTargetDtoFromJson(Map<String, dynamic> json) =>
    _BannerTargetDto(
      type: json['type'] as String,
      comicId: (json['comicId'] as num?)?.toInt(),
      categoryId: json['categoryId'] as String?,
      query: json['query'] as String?,
    );

Map<String, dynamic> _$BannerTargetDtoToJson(_BannerTargetDto instance) =>
    <String, dynamic>{
      'type': instance.type,
      'comicId': ?instance.comicId,
      'categoryId': ?instance.categoryId,
      'query': ?instance.query,
    };

_BannerDto _$BannerDtoFromJson(Map<String, dynamic> json) => _BannerDto(
  id: json['id'] as String,
  title: json['title'] as String,
  subtitle: json['subtitle'] as String,
  image: ImageDto.fromJson(json['image'] as Map<String, dynamic>),
  target: BannerTargetDto.fromJson(json['target'] as Map<String, dynamic>),
);

Map<String, dynamic> _$BannerDtoToJson(_BannerDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'subtitle': instance.subtitle,
      'image': instance.image.toJson(),
      'target': instance.target.toJson(),
    };

_BannersDto _$BannersDtoFromJson(Map<String, dynamic> json) => _BannersDto(
  banners: (json['banners'] as List<dynamic>)
      .map((e) => BannerDto.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$BannersDtoToJson(_BannersDto instance) =>
    <String, dynamic>{
      'banners': instance.banners.map((e) => e.toJson()).toList(),
    };

_DealDto _$DealDtoFromJson(Map<String, dynamic> json) => _DealDto(
  product: ProductDto.fromJson(json['product'] as Map<String, dynamic>),
  originalPriceCents: (json['originalPriceCents'] as num).toInt(),
  dealPriceCents: (json['dealPriceCents'] as num).toInt(),
  discountPercent: (json['discountPercent'] as num).toInt(),
  currency: json['currency'] as String,
  endsAt: json['endsAt'] as String,
);

Map<String, dynamic> _$DealDtoToJson(_DealDto instance) => <String, dynamic>{
  'product': instance.product.toJson(),
  'originalPriceCents': instance.originalPriceCents,
  'dealPriceCents': instance.dealPriceCents,
  'discountPercent': instance.discountPercent,
  'currency': instance.currency,
  'endsAt': instance.endsAt,
};

_DealsDto _$DealsDtoFromJson(Map<String, dynamic> json) => _DealsDto(
  deals: (json['deals'] as List<dynamic>)
      .map((e) => DealDto.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$DealsDtoToJson(_DealsDto instance) => <String, dynamic>{
  'deals': instance.deals.map((e) => e.toJson()).toList(),
};

_CategoryDto _$CategoryDtoFromJson(Map<String, dynamic> json) => _CategoryDto(
  id: json['id'] as String,
  name: json['name'] as String,
  count: (json['count'] as num).toInt(),
  image: ImageDto.fromJson(json['image'] as Map<String, dynamic>),
);

Map<String, dynamic> _$CategoryDtoToJson(_CategoryDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'count': instance.count,
      'image': instance.image.toJson(),
    };

_CategoriesDto _$CategoriesDtoFromJson(Map<String, dynamic> json) =>
    _CategoriesDto(
      categories: (json['categories'] as List<dynamic>)
          .map((e) => CategoryDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$CategoriesDtoToJson(_CategoriesDto instance) =>
    <String, dynamic>{
      'categories': instance.categories.map((e) => e.toJson()).toList(),
    };

_FeaturedDto _$FeaturedDtoFromJson(Map<String, dynamic> json) => _FeaturedDto(
  products: (json['products'] as List<dynamic>)
      .map((e) => ProductDto.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$FeaturedDtoToJson(_FeaturedDto instance) =>
    <String, dynamic>{
      'products': instance.products.map((e) => e.toJson()).toList(),
    };

_CartSummaryDto _$CartSummaryDtoFromJson(Map<String, dynamic> json) =>
    _CartSummaryDto(
      currency: json['currency'] as String,
      itemCount: (json['itemCount'] as num).toInt(),
      totalCents: (json['totalCents'] as num).toInt(),
    );

Map<String, dynamic> _$CartSummaryDtoToJson(_CartSummaryDto instance) =>
    <String, dynamic>{
      'currency': instance.currency,
      'itemCount': instance.itemCount,
      'totalCents': instance.totalCents,
    };
