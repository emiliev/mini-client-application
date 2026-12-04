// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'alert_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AlertDto _$AlertDtoFromJson(Map<String, dynamic> json) => _AlertDto(
  id: (json['id'] as num).toInt(),
  headline: json['headline'] as String,
  topic: json['topic'] as String,
  ageHours: (json['ageHours'] as num).toInt(),
  read: json['read'] as bool,
);

Map<String, dynamic> _$AlertDtoToJson(_AlertDto instance) => <String, dynamic>{
  'id': instance.id,
  'headline': instance.headline,
  'topic': instance.topic,
  'ageHours': instance.ageHours,
  'read': instance.read,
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
