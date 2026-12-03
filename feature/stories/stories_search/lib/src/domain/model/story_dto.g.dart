// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'story_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StoryDto _$StoryDtoFromJson(Map<String, dynamic> json) => _StoryDto(
  id: (json['id'] as num).toInt(),
  title: json['title'] as String,
  cover: StoryCoverDto.fromJson(json['cover'] as Map<String, dynamic>),
);

Map<String, dynamic> _$StoryDtoToJson(_StoryDto instance) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'cover': instance.cover.toJson(),
};

_StoryCoverDto _$StoryCoverDtoFromJson(Map<String, dynamic> json) =>
    _StoryCoverDto(
      path: json['path'] as String,
      variant: json['variant'] as String,
    );

Map<String, dynamic> _$StoryCoverDtoToJson(_StoryCoverDto instance) =>
    <String, dynamic>{'path': instance.path, 'variant': instance.variant};
