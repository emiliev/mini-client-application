import 'package:freezed_annotation/freezed_annotation.dart';

part 'event_dto.freezed.dart';
part 'event_dto.g.dart';

/// One event as `GET /v1/events/:id` sends it (`mcgen fixtures`, resource events), as the page reads it.
@Freezed(fromJson: true, toJson: true)
abstract class EventDto with _$EventDto {
  const factory EventDto({
    required int id,
    required String name,
    required int year,
    required int issues,
    required int tieIns,
    required bool concluded,
  }) = _EventDto;

  factory EventDto.fromJson(Map<String, dynamic> json) =>
      _$EventDtoFromJson(json);
}

/// `GET/PUT/DELETE v1/me/favourites/event/:id`: the answer of a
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
