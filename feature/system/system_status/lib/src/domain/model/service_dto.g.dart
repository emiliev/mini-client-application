// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'service_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ServiceDto _$ServiceDtoFromJson(Map<String, dynamic> json) => _ServiceDto(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  state: json['state'] as String,
  uptime: (json['uptime'] as num).toInt(),
  latencyMs: (json['latencyMs'] as num).toInt(),
);

Map<String, dynamic> _$ServiceDtoToJson(_ServiceDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'state': instance.state,
      'uptime': instance.uptime,
      'latencyMs': instance.latencyMs,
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
