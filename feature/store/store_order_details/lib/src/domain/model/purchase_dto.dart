import 'package:freezed_annotation/freezed_annotation.dart';

part 'purchase_dto.freezed.dart';
part 'purchase_dto.g.dart';

/// One purchase as `GET /v1/purchases/:id` sends it (`mcgen fixtures`, resource purchases), as the page reads it.
@Freezed(fromJson: true, toJson: true)
abstract class PurchaseDto with _$PurchaseDto {
  const factory PurchaseDto({
    required int id,
    required String reference,
    required String status,
    required int items,
    required int total,
  }) = _PurchaseDto;

  factory PurchaseDto.fromJson(Map<String, dynamic> json) =>
      _$PurchaseDtoFromJson(json);
}

/// `GET/PUT/DELETE v1/me/favourites/purchase/:id`: the answer of a
/// favourite read or write.
@Freezed(fromJson: true, toJson: true)
abstract class FavouriteDto with _$FavouriteDto {
  const factory FavouriteDto({
    required String kind,
    required String id,
    required bool favourite,
  }) = _FavouriteDto;

  factory FavouriteDto.fromJson(Map<String, dynamic> json) =>
      _$FavouriteDtoFromJson(json);
}
