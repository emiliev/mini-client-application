import 'package:freezed_annotation/freezed_annotation.dart';

part 'alert_dto.freezed.dart';
part 'alert_dto.g.dart';

/// One alert as `GET /v1/alerts/:id` sends it (`mcgen fixtures`, resource alerts), as the page reads it.
@Freezed(fromJson: true, toJson: true)
abstract class AlertDto with _$AlertDto {
  const factory AlertDto({
    required int id,
    required String headline,
    required String topic,
    required int ageHours,
    required bool read,
  }) = _AlertDto;

  factory AlertDto.fromJson(Map<String, dynamic> json) =>
      _$AlertDtoFromJson(json);
}

/// `GET/PUT/DELETE v1/me/favourites/alert/:id`: the answer of a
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
