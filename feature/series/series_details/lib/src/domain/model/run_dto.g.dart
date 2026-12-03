// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'run_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RunDto _$RunDtoFromJson(Map<String, dynamic> json) => _RunDto(
  id: (json['id'] as num).toInt(),
  title: json['title'] as String,
  status: json['status'] as String,
  issueCount: (json['issueCount'] as num).toInt(),
  startYear: (json['startYear'] as num).toInt(),
);

Map<String, dynamic> _$RunDtoToJson(_RunDto instance) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'status': instance.status,
  'issueCount': instance.issueCount,
  'startYear': instance.startYear,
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
