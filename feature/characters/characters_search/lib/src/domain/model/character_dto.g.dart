// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'character_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CharacterDto _$CharacterDtoFromJson(Map<String, dynamic> json) =>
    _CharacterDto(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      description: json['description'] as String,
      modified: DateTime.parse(json['modified'] as String),
      thumbnail: ThumbnailDto.fromJson(
        json['thumbnail'] as Map<String, dynamic>,
      ),
    );

Map<String, dynamic> _$CharacterDtoToJson(_CharacterDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'modified': instance.modified.toIso8601String(),
      'thumbnail': instance.thumbnail.toJson(),
    };

_ThumbnailDto _$ThumbnailDtoFromJson(Map<String, dynamic> json) =>
    _ThumbnailDto(
      path: json['path'] as String,
      variant: json['variant'] as String,
    );

Map<String, dynamic> _$ThumbnailDtoToJson(_ThumbnailDto instance) =>
    <String, dynamic>{'path': instance.path, 'variant': instance.variant};
