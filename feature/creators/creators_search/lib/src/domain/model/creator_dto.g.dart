// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'creator_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CreatorDto _$CreatorDtoFromJson(Map<String, dynamic> json) => _CreatorDto(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  portrait: CreatorPortraitDto.fromJson(
    json['portrait'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$CreatorDtoToJson(_CreatorDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'portrait': instance.portrait.toJson(),
    };

_CreatorPortraitDto _$CreatorPortraitDtoFromJson(Map<String, dynamic> json) =>
    _CreatorPortraitDto(
      path: json['path'] as String,
      variant: json['variant'] as String,
    );

Map<String, dynamic> _$CreatorPortraitDtoToJson(_CreatorPortraitDto instance) =>
    <String, dynamic>{'path': instance.path, 'variant': instance.variant};
