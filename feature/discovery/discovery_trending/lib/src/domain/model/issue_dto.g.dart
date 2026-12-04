// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'issue_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_IssueDto _$IssueDtoFromJson(Map<String, dynamic> json) => _IssueDto(
  id: (json['id'] as num).toInt(),
  title: json['title'] as String,
  cover: IssueCoverDto.fromJson(json['cover'] as Map<String, dynamic>),
  format: json['format'] as String,
  pages: (json['pages'] as num).toInt(),
  year: (json['year'] as num).toInt(),
  variantCovers: (json['variantCovers'] as num).toInt(),
);

Map<String, dynamic> _$IssueDtoToJson(_IssueDto instance) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'cover': instance.cover.toJson(),
  'format': instance.format,
  'pages': instance.pages,
  'year': instance.year,
  'variantCovers': instance.variantCovers,
};

_IssueCoverDto _$IssueCoverDtoFromJson(Map<String, dynamic> json) =>
    _IssueCoverDto(
      path: json['path'] as String,
      variant: json['variant'] as String,
    );

Map<String, dynamic> _$IssueCoverDtoToJson(_IssueCoverDto instance) =>
    <String, dynamic>{'path': instance.path, 'variant': instance.variant};
