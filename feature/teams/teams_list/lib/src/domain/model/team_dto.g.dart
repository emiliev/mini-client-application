// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'team_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TeamDto _$TeamDtoFromJson(Map<String, dynamic> json) => _TeamDto(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  emblem: TeamEmblemDto.fromJson(json['emblem'] as Map<String, dynamic>),
  base: json['base'] as String,
  founded: (json['founded'] as num).toInt(),
  memberCount: (json['memberCount'] as num).toInt(),
  active: json['active'] as bool,
);

Map<String, dynamic> _$TeamDtoToJson(_TeamDto instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'emblem': instance.emblem.toJson(),
  'base': instance.base,
  'founded': instance.founded,
  'memberCount': instance.memberCount,
  'active': instance.active,
};

_TeamEmblemDto _$TeamEmblemDtoFromJson(Map<String, dynamic> json) =>
    _TeamEmblemDto(
      path: json['path'] as String,
      variant: json['variant'] as String,
    );

Map<String, dynamic> _$TeamEmblemDtoToJson(_TeamEmblemDto instance) =>
    <String, dynamic>{'path': instance.path, 'variant': instance.variant};
