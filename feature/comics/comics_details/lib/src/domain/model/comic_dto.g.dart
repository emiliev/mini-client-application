// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'comic_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ComicDto _$ComicDtoFromJson(Map<String, dynamic> json) => _ComicDto(
  id: (json['id'] as num).toInt(),
  title: json['title'] as String,
  issueNumber: (json['issueNumber'] as num).toInt(),
  seriesId: (json['seriesId'] as num).toInt(),
  releaseDate: json['releaseDate'] as String,
  cover: ImageDto.fromJson(json['cover'] as Map<String, dynamic>),
  description: json['description'] as String,
  series: SeriesRefDto.fromJson(json['series'] as Map<String, dynamic>),
  creators: (json['creators'] as List<dynamic>)
      .map((e) => CreditDto.fromJson(e as Map<String, dynamic>))
      .toList(),
  characterIds: (json['characterIds'] as List<dynamic>)
      .map((e) => (e as num).toInt())
      .toList(),
  characters: (json['characters'] as List<dynamic>)
      .map((e) => CastMemberDto.fromJson(e as Map<String, dynamic>))
      .toList(),
  price: PriceDto.fromJson(json['price'] as Map<String, dynamic>),
  pageCount: (json['pageCount'] as num).toInt(),
  variants: (json['variants'] as List<dynamic>)
      .map((e) => VariantDto.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$ComicDtoToJson(_ComicDto instance) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'issueNumber': instance.issueNumber,
  'seriesId': instance.seriesId,
  'releaseDate': instance.releaseDate,
  'cover': instance.cover.toJson(),
  'description': instance.description,
  'series': instance.series.toJson(),
  'creators': instance.creators.map((e) => e.toJson()).toList(),
  'characterIds': instance.characterIds,
  'characters': instance.characters.map((e) => e.toJson()).toList(),
  'price': instance.price.toJson(),
  'pageCount': instance.pageCount,
  'variants': instance.variants.map((e) => e.toJson()).toList(),
};

_ImageDto _$ImageDtoFromJson(Map<String, dynamic> json) =>
    _ImageDto(path: json['path'] as String, variant: json['variant'] as String);

Map<String, dynamic> _$ImageDtoToJson(_ImageDto instance) => <String, dynamic>{
  'path': instance.path,
  'variant': instance.variant,
};

_SeriesRefDto _$SeriesRefDtoFromJson(Map<String, dynamic> json) =>
    _SeriesRefDto(
      id: (json['id'] as num).toInt(),
      title: json['title'] as String,
    );

Map<String, dynamic> _$SeriesRefDtoToJson(_SeriesRefDto instance) =>
    <String, dynamic>{'id': instance.id, 'title': instance.title};

_CreditDto _$CreditDtoFromJson(Map<String, dynamic> json) => _CreditDto(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  role: json['role'] as String,
);

Map<String, dynamic> _$CreditDtoToJson(_CreditDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'role': instance.role,
    };

_PriceDto _$PriceDtoFromJson(Map<String, dynamic> json) => _PriceDto(
  amountCents: (json['amountCents'] as num).toInt(),
  currency: json['currency'] as String,
);

Map<String, dynamic> _$PriceDtoToJson(_PriceDto instance) => <String, dynamic>{
  'amountCents': instance.amountCents,
  'currency': instance.currency,
};

_VariantDto _$VariantDtoFromJson(Map<String, dynamic> json) => _VariantDto(
  label: json['label'] as String,
  cover: ImageDto.fromJson(json['cover'] as Map<String, dynamic>),
);

Map<String, dynamic> _$VariantDtoToJson(_VariantDto instance) =>
    <String, dynamic>{
      'label': instance.label,
      'cover': instance.cover.toJson(),
    };

_CastMemberDto _$CastMemberDtoFromJson(Map<String, dynamic> json) =>
    _CastMemberDto(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      thumbnail: ImageDto.fromJson(json['thumbnail'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$CastMemberDtoToJson(_CastMemberDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'thumbnail': instance.thumbnail.toJson(),
    };

_FavouriteDto _$FavouriteDtoFromJson(Map<String, dynamic> json) =>
    _FavouriteDto(
      kind: json['kind'] as String,
      id: json['id'] as String,
      favourite: json['favourite'] as bool,
    );

Map<String, dynamic> _$FavouriteDtoToJson(_FavouriteDto instance) =>
    <String, dynamic>{
      'kind': instance.kind,
      'id': instance.id,
      'favourite': instance.favourite,
    };
