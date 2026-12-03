// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'character_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CharacterDto _$CharacterDtoFromJson(
  Map<String, dynamic> json,
) => _CharacterDto(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  aliases: (json['aliases'] as List<dynamic>).map((e) => e as String).toList(),
  description: json['description'] as String,
  modified: json['modified'] as String,
  thumbnail: ImageDto.fromJson(json['thumbnail'] as Map<String, dynamic>),
  powers: (json['powers'] as List<dynamic>).map((e) => e as String).toList(),
  stats: Map<String, int>.from(json['stats'] as Map),
  team: json['team'] as String,
  origin: json['origin'] as String,
  firstAppearanceYear: (json['firstAppearanceYear'] as num).toInt(),
  appearances: AppearancesDto.fromJson(
    json['appearances'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$CharacterDtoToJson(_CharacterDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'aliases': instance.aliases,
      'description': instance.description,
      'modified': instance.modified,
      'thumbnail': instance.thumbnail.toJson(),
      'powers': instance.powers,
      'stats': instance.stats,
      'team': instance.team,
      'origin': instance.origin,
      'firstAppearanceYear': instance.firstAppearanceYear,
      'appearances': instance.appearances.toJson(),
    };

_ImageDto _$ImageDtoFromJson(Map<String, dynamic> json) =>
    _ImageDto(path: json['path'] as String, variant: json['variant'] as String);

Map<String, dynamic> _$ImageDtoToJson(_ImageDto instance) => <String, dynamic>{
  'path': instance.path,
  'variant': instance.variant,
};

_AppearancesDto _$AppearancesDtoFromJson(Map<String, dynamic> json) =>
    _AppearancesDto(
      comics: (json['comics'] as num).toInt(),
      series: (json['series'] as num).toInt(),
      events: (json['events'] as num).toInt(),
    );

Map<String, dynamic> _$AppearancesDtoToJson(_AppearancesDto instance) =>
    <String, dynamic>{
      'comics': instance.comics,
      'series': instance.series,
      'events': instance.events,
    };

_ComicsPageDto _$ComicsPageDtoFromJson(Map<String, dynamic> json) =>
    _ComicsPageDto(
      offset: (json['offset'] as num).toInt(),
      limit: (json['limit'] as num).toInt(),
      total: (json['total'] as num).toInt(),
      count: (json['count'] as num).toInt(),
      results: (json['results'] as List<dynamic>)
          .map((e) => ComicSummaryDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ComicsPageDtoToJson(_ComicsPageDto instance) =>
    <String, dynamic>{
      'offset': instance.offset,
      'limit': instance.limit,
      'total': instance.total,
      'count': instance.count,
      'results': instance.results.map((e) => e.toJson()).toList(),
    };

_ComicSummaryDto _$ComicSummaryDtoFromJson(Map<String, dynamic> json) =>
    _ComicSummaryDto(
      id: (json['id'] as num).toInt(),
      title: json['title'] as String,
      issueNumber: (json['issueNumber'] as num).toInt(),
      seriesId: (json['seriesId'] as num).toInt(),
      releaseDate: json['releaseDate'] as String,
      cover: ImageDto.fromJson(json['cover'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ComicSummaryDtoToJson(_ComicSummaryDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'issueNumber': instance.issueNumber,
      'seriesId': instance.seriesId,
      'releaseDate': instance.releaseDate,
      'cover': instance.cover.toJson(),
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
