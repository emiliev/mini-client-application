// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'download_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DownloadDto _$DownloadDtoFromJson(Map<String, dynamic> json) => _DownloadDto(
  id: (json['id'] as num).toInt(),
  title: json['title'] as String,
  cover: DownloadCoverDto.fromJson(json['cover'] as Map<String, dynamic>),
  sizeMb: (json['sizeMb'] as num).toInt(),
  expiresInDays: (json['expiresInDays'] as num).toInt(),
);

Map<String, dynamic> _$DownloadDtoToJson(_DownloadDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'cover': instance.cover.toJson(),
      'sizeMb': instance.sizeMb,
      'expiresInDays': instance.expiresInDays,
    };

_DownloadCoverDto _$DownloadCoverDtoFromJson(Map<String, dynamic> json) =>
    _DownloadCoverDto(
      path: json['path'] as String,
      variant: json['variant'] as String,
    );

Map<String, dynamic> _$DownloadCoverDtoToJson(_DownloadCoverDto instance) =>
    <String, dynamic>{'path': instance.path, 'variant': instance.variant};
