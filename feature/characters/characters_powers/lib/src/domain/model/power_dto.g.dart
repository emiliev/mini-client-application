// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'power_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PowerDto _$PowerDtoFromJson(Map<String, dynamic> json) => _PowerDto(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  category: json['category'] as String,
  rank: (json['rank'] as num).toInt(),
  rare: json['rare'] as bool,
);

Map<String, dynamic> _$PowerDtoToJson(_PowerDto instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'category': instance.category,
  'rank': instance.rank,
  'rare': instance.rare,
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
