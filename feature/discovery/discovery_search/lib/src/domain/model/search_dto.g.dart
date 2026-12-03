// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'search_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SearchResponseDto _$SearchResponseDtoFromJson(Map<String, dynamic> json) =>
    _SearchResponseDto(
      query: json['query'] as String,
      groups: (json['groups'] as List<dynamic>)
          .map((e) => SearchGroupDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$SearchResponseDtoToJson(_SearchResponseDto instance) =>
    <String, dynamic>{
      'query': instance.query,
      'groups': instance.groups.map((e) => e.toJson()).toList(),
    };

_SearchGroupDto _$SearchGroupDtoFromJson(Map<String, dynamic> json) =>
    _SearchGroupDto(
      type: json['type'] as String,
      total: (json['total'] as num).toInt(),
      results: (json['results'] as List<dynamic>)
          .map((e) => SearchResultDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$SearchGroupDtoToJson(_SearchGroupDto instance) =>
    <String, dynamic>{
      'type': instance.type,
      'total': instance.total,
      'results': instance.results.map((e) => e.toJson()).toList(),
    };

_SearchResultDto _$SearchResultDtoFromJson(Map<String, dynamic> json) =>
    _SearchResultDto(
      id: (json['id'] as num).toInt(),
      type: json['type'] as String,
      title: json['title'] as String,
      subtitle: json['subtitle'] as String?,
      thumbnail: SearchImageDto.fromJson(
        json['thumbnail'] as Map<String, dynamic>,
      ),
    );

Map<String, dynamic> _$SearchResultDtoToJson(_SearchResultDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'type': instance.type,
      'title': instance.title,
      'subtitle': ?instance.subtitle,
      'thumbnail': instance.thumbnail.toJson(),
    };

_SearchImageDto _$SearchImageDtoFromJson(Map<String, dynamic> json) =>
    _SearchImageDto(
      path: json['path'] as String,
      variant: json['variant'] as String,
    );

Map<String, dynamic> _$SearchImageDtoToJson(_SearchImageDto instance) =>
    <String, dynamic>{'path': instance.path, 'variant': instance.variant};
