import 'package:freezed_annotation/freezed_annotation.dart';

part 'location_dto.freezed.dart';
part 'location_dto.g.dart';

/// One location as `GET /v1/locations/:id` sends it (`mcgen fixtures`, resource locations), as the page reads it.
@Freezed(fromJson: true, toJson: true)
abstract class LocationDto with _$LocationDto {
  const factory LocationDto({
    required int id,
    required String name,
    required String region,
    required int residents,
    required bool hidden,
  }) = _LocationDto;

  factory LocationDto.fromJson(Map<String, dynamic> json) =>
      _$LocationDtoFromJson(json);
}

/// `GET/PUT/DELETE v1/me/favourites/location/:id`: the answer of a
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
