// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reading_list_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ReadingListDto _$ReadingListDtoFromJson(Map<String, dynamic> json) =>
    _ReadingListDto(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      visibility: json['visibility'] as String,
      itemCount: (json['itemCount'] as num).toInt(),
      updatedAt: json['updatedAt'] as String,
      items: (json['items'] as List<dynamic>)
          .map((e) => ReadingListItemDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ReadingListDtoToJson(_ReadingListDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'visibility': instance.visibility,
      'itemCount': instance.itemCount,
      'updatedAt': instance.updatedAt,
      'items': instance.items.map((e) => e.toJson()).toList(),
    };

_ReadingListItemDto _$ReadingListItemDtoFromJson(Map<String, dynamic> json) =>
    _ReadingListItemDto(
      id: (json['id'] as num).toInt(),
      title: json['title'] as String,
      thumbnail: ImageDto.fromJson(json['thumbnail'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ReadingListItemDtoToJson(_ReadingListItemDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'thumbnail': instance.thumbnail.toJson(),
    };

_ImageDto _$ImageDtoFromJson(Map<String, dynamic> json) =>
    _ImageDto(path: json['path'] as String, variant: json['variant'] as String);

Map<String, dynamic> _$ImageDtoToJson(_ImageDto instance) => <String, dynamic>{
  'path': instance.path,
  'variant': instance.variant,
};

_CreateReadingListDto _$CreateReadingListDtoFromJson(
  Map<String, dynamic> json,
) => _CreateReadingListDto(
  name: json['name'] as String,
  description: json['description'] as String,
  visibility: json['visibility'] as String,
  comicIds: (json['comicIds'] as List<dynamic>)
      .map((e) => (e as num).toInt())
      .toList(),
);

Map<String, dynamic> _$CreateReadingListDtoToJson(
  _CreateReadingListDto instance,
) => <String, dynamic>{
  'name': instance.name,
  'description': instance.description,
  'visibility': instance.visibility,
  'comicIds': instance.comicIds,
};

_ReadingListDetailsDto _$ReadingListDetailsDtoFromJson(
  Map<String, dynamic> json,
) => _ReadingListDetailsDto(
  name: json['name'] as String,
  description: json['description'] as String,
  visibility: json['visibility'] as String,
);

Map<String, dynamic> _$ReadingListDetailsDtoToJson(
  _ReadingListDetailsDto instance,
) => <String, dynamic>{
  'name': instance.name,
  'description': instance.description,
  'visibility': instance.visibility,
};

_ReadingListItemsDto _$ReadingListItemsDtoFromJson(Map<String, dynamic> json) =>
    _ReadingListItemsDto(
      comicIds: (json['comicIds'] as List<dynamic>)
          .map((e) => (e as num).toInt())
          .toList(),
    );

Map<String, dynamic> _$ReadingListItemsDtoToJson(
  _ReadingListItemsDto instance,
) => <String, dynamic>{'comicIds': instance.comicIds};

_ComicHitDto _$ComicHitDtoFromJson(Map<String, dynamic> json) => _ComicHitDto(
  id: (json['id'] as num).toInt(),
  title: json['title'] as String,
  issueNumber: (json['issueNumber'] as num).toInt(),
  seriesId: (json['seriesId'] as num).toInt(),
  releaseDate: json['releaseDate'] as String,
  cover: ImageDto.fromJson(json['cover'] as Map<String, dynamic>),
);

Map<String, dynamic> _$ComicHitDtoToJson(_ComicHitDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'issueNumber': instance.issueNumber,
      'seriesId': instance.seriesId,
      'releaseDate': instance.releaseDate,
      'cover': instance.cover.toJson(),
    };
