// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'purchase_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PurchaseDto _$PurchaseDtoFromJson(Map<String, dynamic> json) => _PurchaseDto(
  id: (json['id'] as num).toInt(),
  reference: json['reference'] as String,
  status: json['status'] as String,
  items: (json['items'] as num).toInt(),
  total: (json['total'] as num).toInt(),
);

Map<String, dynamic> _$PurchaseDtoToJson(_PurchaseDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'reference': instance.reference,
      'status': instance.status,
      'items': instance.items,
      'total': instance.total,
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
