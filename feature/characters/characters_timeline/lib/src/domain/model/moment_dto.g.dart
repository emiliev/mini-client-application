// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'moment_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MomentDto _$MomentDtoFromJson(Map<String, dynamic> json) => _MomentDto(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  year: (json['year'] as num).toInt(),
  issue: (json['issue'] as num).toInt(),
  era: json['era'] as String,
);

Map<String, dynamic> _$MomentDtoToJson(_MomentDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'year': instance.year,
      'issue': instance.issue,
      'era': instance.era,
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
