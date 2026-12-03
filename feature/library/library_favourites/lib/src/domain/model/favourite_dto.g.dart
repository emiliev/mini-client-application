// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'favourite_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FavouriteDto _$FavouriteDtoFromJson(Map<String, dynamic> json) =>
    _FavouriteDto(
      id: (json['id'] as num).toInt(),
      title: json['title'] as String,
      cover: FavouriteCoverDto.fromJson(json['cover'] as Map<String, dynamic>),
      kind: json['kind'] as String,
      addedDaysAgo: (json['addedDaysAgo'] as num).toInt(),
    );

Map<String, dynamic> _$FavouriteDtoToJson(_FavouriteDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'cover': instance.cover.toJson(),
      'kind': instance.kind,
      'addedDaysAgo': instance.addedDaysAgo,
    };

_FavouriteCoverDto _$FavouriteCoverDtoFromJson(Map<String, dynamic> json) =>
    _FavouriteCoverDto(
      path: json['path'] as String,
      variant: json['variant'] as String,
    );

Map<String, dynamic> _$FavouriteCoverDtoToJson(_FavouriteCoverDto instance) =>
    <String, dynamic>{'path': instance.path, 'variant': instance.variant};
