// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'release_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ReleaseDto _$ReleaseDtoFromJson(Map<String, dynamic> json) => _ReleaseDto(
  id: (json['id'] as num).toInt(),
  title: json['title'] as String,
  banner: ReleaseBannerDto.fromJson(json['banner'] as Map<String, dynamic>),
  issues: (json['issues'] as num).toInt(),
  year: (json['year'] as num).toInt(),
  highlighted: json['highlighted'] as bool,
);

Map<String, dynamic> _$ReleaseDtoToJson(_ReleaseDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'banner': instance.banner.toJson(),
      'issues': instance.issues,
      'year': instance.year,
      'highlighted': instance.highlighted,
    };

_ReleaseBannerDto _$ReleaseBannerDtoFromJson(Map<String, dynamic> json) =>
    _ReleaseBannerDto(
      path: json['path'] as String,
      variant: json['variant'] as String,
    );

Map<String, dynamic> _$ReleaseBannerDtoToJson(_ReleaseBannerDto instance) =>
    <String, dynamic>{'path': instance.path, 'variant': instance.variant};
