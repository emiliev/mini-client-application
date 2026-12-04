// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:freezed_annotation/freezed_annotation.dart';

part 'promotion_dto.freezed.dart';
part 'promotion_dto.g.dart';

/// One promotion as `GET /v1/promotions` sends it (`mcgen fixtures`, resource promotions).
@Freezed(fromJson: true, toJson: true)
abstract class PromotionDto with _$PromotionDto {
  @JsonSerializable(explicitToJson: true)
  const factory PromotionDto({
    required int id,
    required String name,
    required PromotionBannerDto banner,
    required int discount,
    required int endsInDays,
    required bool membersOnly,
  }) = _PromotionDto;

  factory PromotionDto.fromJson(Map<String, dynamic> json) =>
      _$PromotionDtoFromJson(json);
}

/// The banner as the backend sends it.
@Freezed(fromJson: true, toJson: true)
abstract class PromotionBannerDto with _$PromotionBannerDto {
  const factory PromotionBannerDto({
    required String path,
    required String variant,
  }) = _PromotionBannerDto;

  factory PromotionBannerDto.fromJson(Map<String, dynamic> json) =>
      _$PromotionBannerDtoFromJson(json);
}
