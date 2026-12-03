// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'run_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RunDto _$RunDtoFromJson(Map<String, dynamic> json) => _RunDto(
  id: (json['id'] as num).toInt(),
  title: json['title'] as String,
  cover: RunCoverDto.fromJson(json['cover'] as Map<String, dynamic>),
  status: json['status'] as String,
  issueCount: (json['issueCount'] as num).toInt(),
  startYear: (json['startYear'] as num).toInt(),
);

Map<String, dynamic> _$RunDtoToJson(_RunDto instance) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'cover': instance.cover.toJson(),
  'status': instance.status,
  'issueCount': instance.issueCount,
  'startYear': instance.startYear,
};

_RunCoverDto _$RunCoverDtoFromJson(Map<String, dynamic> json) => _RunCoverDto(
  path: json['path'] as String,
  variant: json['variant'] as String,
);

Map<String, dynamic> _$RunCoverDtoToJson(_RunCoverDto instance) =>
    <String, dynamic>{'path': instance.path, 'variant': instance.variant};
