// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'appearance_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AppearanceDto _$AppearanceDtoFromJson(Map<String, dynamic> json) =>
    _AppearanceDto(
      id: (json['id'] as num).toInt(),
      title: json['title'] as String,
      cover: AppearanceCoverDto.fromJson(json['cover'] as Map<String, dynamic>),
      role: json['role'] as String,
      year: (json['year'] as num).toInt(),
      pages: (json['pages'] as num).toInt(),
    );

Map<String, dynamic> _$AppearanceDtoToJson(_AppearanceDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'cover': instance.cover.toJson(),
      'role': instance.role,
      'year': instance.year,
      'pages': instance.pages,
    };

_AppearanceCoverDto _$AppearanceCoverDtoFromJson(Map<String, dynamic> json) =>
    _AppearanceCoverDto(
      path: json['path'] as String,
      variant: json['variant'] as String,
    );

Map<String, dynamic> _$AppearanceCoverDtoToJson(_AppearanceCoverDto instance) =>
    <String, dynamic>{'path': instance.path, 'variant': instance.variant};
