// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'arc_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ArcDto _$ArcDtoFromJson(Map<String, dynamic> json) => _ArcDto(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  banner: ArcBannerDto.fromJson(json['banner'] as Map<String, dynamic>),
  issueSpan: (json['issueSpan'] as num).toInt(),
  crossover: json['crossover'] as bool,
);

Map<String, dynamic> _$ArcDtoToJson(_ArcDto instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'banner': instance.banner.toJson(),
  'issueSpan': instance.issueSpan,
  'crossover': instance.crossover,
};

_ArcBannerDto _$ArcBannerDtoFromJson(Map<String, dynamic> json) =>
    _ArcBannerDto(
      path: json['path'] as String,
      variant: json['variant'] as String,
    );

Map<String, dynamic> _$ArcBannerDtoToJson(_ArcBannerDto instance) =>
    <String, dynamic>{'path': instance.path, 'variant': instance.variant};
