// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'purchase_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PurchaseDto _$PurchaseDtoFromJson(Map<String, dynamic> json) => _PurchaseDto(
  id: (json['id'] as num).toInt(),
  reference: json['reference'] as String,
  cover: PurchaseCoverDto.fromJson(json['cover'] as Map<String, dynamic>),
  status: json['status'] as String,
  items: (json['items'] as num).toInt(),
  total: (json['total'] as num).toInt(),
);

Map<String, dynamic> _$PurchaseDtoToJson(_PurchaseDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'reference': instance.reference,
      'cover': instance.cover.toJson(),
      'status': instance.status,
      'items': instance.items,
      'total': instance.total,
    };

_PurchaseCoverDto _$PurchaseCoverDtoFromJson(Map<String, dynamic> json) =>
    _PurchaseCoverDto(
      path: json['path'] as String,
      variant: json['variant'] as String,
    );

Map<String, dynamic> _$PurchaseCoverDtoToJson(_PurchaseCoverDto instance) =>
    <String, dynamic>{'path': instance.path, 'variant': instance.variant};
