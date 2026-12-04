// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:freezed_annotation/freezed_annotation.dart';

part 'product_dto.freezed.dart';
part 'product_dto.g.dart';

/// One product as `GET /v1/products` sends it (`mcgen fixtures`, resource products).
@Freezed(fromJson: true, toJson: true)
abstract class ProductDto with _$ProductDto {
  @JsonSerializable(explicitToJson: true)
  const factory ProductDto({
    required int id,
    required String name,
    required ProductCoverDto cover,
    required int price,
    required int stock,
    required bool digital,
  }) = _ProductDto;

  factory ProductDto.fromJson(Map<String, dynamic> json) =>
      _$ProductDtoFromJson(json);
}

/// The cover as the backend sends it.
@Freezed(fromJson: true, toJson: true)
abstract class ProductCoverDto with _$ProductCoverDto {
  const factory ProductCoverDto({
    required String path,
    required String variant,
  }) = _ProductCoverDto;

  factory ProductCoverDto.fromJson(Map<String, dynamic> json) =>
      _$ProductCoverDtoFromJson(json);
}
