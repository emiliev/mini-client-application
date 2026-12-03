// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:freezed_annotation/freezed_annotation.dart';

part 'favourite_dto.freezed.dart';
part 'favourite_dto.g.dart';

/// One favourite as `GET /v1/favourites` sends it (`mcgen fixtures`, resource favourites).
@Freezed(fromJson: true, toJson: true)
abstract class FavouriteDto with _$FavouriteDto {
  @JsonSerializable(explicitToJson: true)
  const factory FavouriteDto({
    required int id,
    required String title,
    required FavouriteCoverDto cover,
    required String kind,
    required int addedDaysAgo,
  }) = _FavouriteDto;

  factory FavouriteDto.fromJson(Map<String, dynamic> json) =>
      _$FavouriteDtoFromJson(json);
}

/// The cover as the backend sends it.
@Freezed(fromJson: true, toJson: true)
abstract class FavouriteCoverDto with _$FavouriteCoverDto {
  const factory FavouriteCoverDto({
    required String path,
    required String variant,
  }) = _FavouriteCoverDto;

  factory FavouriteCoverDto.fromJson(Map<String, dynamic> json) =>
      _$FavouriteCoverDtoFromJson(json);
}
