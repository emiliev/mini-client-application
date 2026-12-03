// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'avatar_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AvatarDto _$AvatarDtoFromJson(Map<String, dynamic> json) => _AvatarDto(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  animated: json['animated'] as bool,
);

Map<String, dynamic> _$AvatarDtoToJson(_AvatarDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'animated': instance.animated,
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
