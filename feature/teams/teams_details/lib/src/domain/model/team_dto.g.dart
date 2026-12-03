// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'team_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TeamDto _$TeamDtoFromJson(Map<String, dynamic> json) => _TeamDto(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  base: json['base'] as String,
  founded: (json['founded'] as num).toInt(),
  memberCount: (json['memberCount'] as num).toInt(),
  active: json['active'] as bool,
);

Map<String, dynamic> _$TeamDtoToJson(_TeamDto instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'base': instance.base,
  'founded': instance.founded,
  'memberCount': instance.memberCount,
  'active': instance.active,
};

_FavouriteDto _$FavouriteDtoFromJson(Map<String, dynamic> json) =>
    _FavouriteDto(
      kind: json['kind'] as String,
      id: json['id'] as String,
      favourite: json['favourite'] as bool,
    );

Map<String, dynamic> _$FavouriteDtoToJson(_FavouriteDto instance) =>
    <String, dynamic>{
      'kind': instance.kind,
      'id': instance.id,
      'favourite': instance.favourite,
    };
