// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'alert_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AlertDto _$AlertDtoFromJson(Map<String, dynamic> json) => _AlertDto(
  id: (json['id'] as num).toInt(),
  headline: json['headline'] as String,
  icon: AlertIconDto.fromJson(json['icon'] as Map<String, dynamic>),
  topic: json['topic'] as String,
  ageHours: (json['ageHours'] as num).toInt(),
  read: json['read'] as bool,
);

Map<String, dynamic> _$AlertDtoToJson(_AlertDto instance) => <String, dynamic>{
  'id': instance.id,
  'headline': instance.headline,
  'icon': instance.icon.toJson(),
  'topic': instance.topic,
  'ageHours': instance.ageHours,
  'read': instance.read,
};

_AlertIconDto _$AlertIconDtoFromJson(Map<String, dynamic> json) =>
    _AlertIconDto(
      path: json['path'] as String,
      variant: json['variant'] as String,
    );

Map<String, dynamic> _$AlertIconDtoToJson(_AlertIconDto instance) =>
    <String, dynamic>{'path': instance.path, 'variant': instance.variant};
