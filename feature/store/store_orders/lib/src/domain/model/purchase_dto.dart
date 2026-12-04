// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:freezed_annotation/freezed_annotation.dart';

part 'purchase_dto.freezed.dart';
part 'purchase_dto.g.dart';

/// One purchase as `GET /v1/purchases` sends it (`mcgen fixtures`, resource purchases).
@Freezed(fromJson: true, toJson: true)
abstract class PurchaseDto with _$PurchaseDto {
  @JsonSerializable(explicitToJson: true)
  const factory PurchaseDto({
    required int id,
    required String reference,
    required PurchaseCoverDto cover,
    required String status,
    required int items,
    required int total,
  }) = _PurchaseDto;

  factory PurchaseDto.fromJson(Map<String, dynamic> json) =>
      _$PurchaseDtoFromJson(json);
}

/// The cover as the backend sends it.
@Freezed(fromJson: true, toJson: true)
abstract class PurchaseCoverDto with _$PurchaseCoverDto {
  const factory PurchaseCoverDto({
    required String path,
    required String variant,
  }) = _PurchaseCoverDto;

  factory PurchaseCoverDto.fromJson(Map<String, dynamic> json) =>
      _$PurchaseCoverDtoFromJson(json);
}
