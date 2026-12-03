// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'event_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_EventDto _$EventDtoFromJson(Map<String, dynamic> json) => _EventDto(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  banner: EventBannerDto.fromJson(json['banner'] as Map<String, dynamic>),
  year: (json['year'] as num).toInt(),
  issues: (json['issues'] as num).toInt(),
  tieIns: (json['tieIns'] as num).toInt(),
  concluded: json['concluded'] as bool,
);

Map<String, dynamic> _$EventDtoToJson(_EventDto instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'banner': instance.banner.toJson(),
  'year': instance.year,
  'issues': instance.issues,
  'tieIns': instance.tieIns,
  'concluded': instance.concluded,
};

_EventBannerDto _$EventBannerDtoFromJson(Map<String, dynamic> json) =>
    _EventBannerDto(
      path: json['path'] as String,
      variant: json['variant'] as String,
    );

Map<String, dynamic> _$EventBannerDtoToJson(_EventBannerDto instance) =>
    <String, dynamic>{'path': instance.path, 'variant': instance.variant};
