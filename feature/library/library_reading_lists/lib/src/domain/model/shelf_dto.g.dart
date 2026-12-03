// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shelf_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ShelfDto _$ShelfDtoFromJson(Map<String, dynamic> json) => _ShelfDto(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  cover: ShelfCoverDto.fromJson(json['cover'] as Map<String, dynamic>),
  comics: (json['comics'] as num).toInt(),
  public: json['public'] as bool,
);

Map<String, dynamic> _$ShelfDtoToJson(_ShelfDto instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'cover': instance.cover.toJson(),
  'comics': instance.comics,
  'public': instance.public,
};

_ShelfCoverDto _$ShelfCoverDtoFromJson(Map<String, dynamic> json) =>
    _ShelfCoverDto(
      path: json['path'] as String,
      variant: json['variant'] as String,
    );

Map<String, dynamic> _$ShelfCoverDtoToJson(_ShelfCoverDto instance) =>
    <String, dynamic>{'path': instance.path, 'variant': instance.variant};
