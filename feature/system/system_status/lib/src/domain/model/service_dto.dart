import 'package:freezed_annotation/freezed_annotation.dart';

part 'service_dto.freezed.dart';
part 'service_dto.g.dart';

/// One service as `GET /v1/services/:id` sends it (`mcgen fixtures`, resource services), as the page reads it.
@Freezed(fromJson: true, toJson: true)
abstract class ServiceDto with _$ServiceDto {
  const factory ServiceDto({
    required int id,
    required String name,
    required String state,
    required int uptime,
    required int latencyMs,
  }) = _ServiceDto;

  factory ServiceDto.fromJson(Map<String, dynamic> json) =>
      _$ServiceDtoFromJson(json);
}

/// `GET/PUT/DELETE v1/me/favourites/service/:id`: the answer of a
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
