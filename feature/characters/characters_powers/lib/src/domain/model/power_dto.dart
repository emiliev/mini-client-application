import 'package:freezed_annotation/freezed_annotation.dart';

part 'power_dto.freezed.dart';
part 'power_dto.g.dart';

/// One power as `GET /v1/powers/:id` sends it (`mcgen fixtures`, resource powers), as the page reads it.
@Freezed(fromJson: true, toJson: true)
abstract class PowerDto with _$PowerDto {
  const factory PowerDto({
    required int id,
    required String name,
    required String category,
    required int rank,
    required bool rare,
  }) = _PowerDto;

  factory PowerDto.fromJson(Map<String, dynamic> json) =>
      _$PowerDtoFromJson(json);
}

/// `GET/PUT/DELETE v1/me/favourites/power/:id`: the answer of a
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
