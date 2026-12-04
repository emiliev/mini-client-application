// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ProductDto _$ProductDtoFromJson(Map<String, dynamic> json) => _ProductDto(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  cover: ProductCoverDto.fromJson(json['cover'] as Map<String, dynamic>),
  price: (json['price'] as num).toInt(),
  stock: (json['stock'] as num).toInt(),
  digital: json['digital'] as bool,
);

Map<String, dynamic> _$ProductDtoToJson(_ProductDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'cover': instance.cover.toJson(),
      'price': instance.price,
      'stock': instance.stock,
      'digital': instance.digital,
    };

_ProductCoverDto _$ProductCoverDtoFromJson(Map<String, dynamic> json) =>
    _ProductCoverDto(
      path: json['path'] as String,
      variant: json['variant'] as String,
    );

Map<String, dynamic> _$ProductCoverDtoToJson(_ProductCoverDto instance) =>
    <String, dynamic>{'path': instance.path, 'variant': instance.variant};
