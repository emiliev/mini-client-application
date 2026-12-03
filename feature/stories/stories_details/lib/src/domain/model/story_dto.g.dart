// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'story_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StoryDto _$StoryDtoFromJson(Map<String, dynamic> json) => _StoryDto(
  id: (json['id'] as num).toInt(),
  title: json['title'] as String,
  parts: (json['parts'] as num).toInt(),
  startIssue: (json['startIssue'] as num).toInt(),
  tone: json['tone'] as String,
);

Map<String, dynamic> _$StoryDtoToJson(_StoryDto instance) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'parts': instance.parts,
  'startIssue': instance.startIssue,
  'tone': instance.tone,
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
