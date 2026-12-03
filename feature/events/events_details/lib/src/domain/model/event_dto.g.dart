// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'event_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_EventDto _$EventDtoFromJson(Map<String, dynamic> json) => _EventDto(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  year: (json['year'] as num).toInt(),
  issues: (json['issues'] as num).toInt(),
  tieIns: (json['tieIns'] as num).toInt(),
  concluded: json['concluded'] as bool,
);

Map<String, dynamic> _$EventDtoToJson(_EventDto instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'year': instance.year,
  'issues': instance.issues,
  'tieIns': instance.tieIns,
  'concluded': instance.concluded,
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
