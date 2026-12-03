// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'volume_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_VolumeDto _$VolumeDtoFromJson(Map<String, dynamic> json) => _VolumeDto(
  id: (json['id'] as num).toInt(),
  title: json['title'] as String,
  cover: VolumeCoverDto.fromJson(json['cover'] as Map<String, dynamic>),
  condition: json['condition'] as String,
  offline: json['offline'] as bool,
  valueCents: (json['valueCents'] as num).toInt(),
);

Map<String, dynamic> _$VolumeDtoToJson(_VolumeDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'cover': instance.cover.toJson(),
      'condition': instance.condition,
      'offline': instance.offline,
      'valueCents': instance.valueCents,
    };

_VolumeCoverDto _$VolumeCoverDtoFromJson(Map<String, dynamic> json) =>
    _VolumeCoverDto(
      path: json['path'] as String,
      variant: json['variant'] as String,
    );

Map<String, dynamic> _$VolumeCoverDtoToJson(_VolumeCoverDto instance) =>
    <String, dynamic>{'path': instance.path, 'variant': instance.variant};
