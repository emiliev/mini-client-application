// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'location_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LocationDto _$LocationDtoFromJson(Map<String, dynamic> json) => _LocationDto(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  picture: LocationPictureDto.fromJson(json['picture'] as Map<String, dynamic>),
  region: json['region'] as String,
  residents: (json['residents'] as num).toInt(),
  hidden: json['hidden'] as bool,
);

Map<String, dynamic> _$LocationDtoToJson(_LocationDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'picture': instance.picture.toJson(),
      'region': instance.region,
      'residents': instance.residents,
      'hidden': instance.hidden,
    };

_LocationPictureDto _$LocationPictureDtoFromJson(Map<String, dynamic> json) =>
    _LocationPictureDto(
      path: json['path'] as String,
      variant: json['variant'] as String,
    );

Map<String, dynamic> _$LocationPictureDtoToJson(_LocationPictureDto instance) =>
    <String, dynamic>{'path': instance.path, 'variant': instance.variant};
