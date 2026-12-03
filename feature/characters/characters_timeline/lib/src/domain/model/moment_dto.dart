import 'package:freezed_annotation/freezed_annotation.dart';

part 'moment_dto.freezed.dart';
part 'moment_dto.g.dart';

/// One moment as `GET /v1/moments/:id` sends it (`mcgen fixtures`, resource moments), as the page reads it.
@Freezed(fromJson: true, toJson: true)
abstract class MomentDto with _$MomentDto {
  const factory MomentDto({
    required int id,
    required String name,
    required int year,
    required int issue,
    required String era,
  }) = _MomentDto;

  factory MomentDto.fromJson(Map<String, dynamic> json) =>
      _$MomentDtoFromJson(json);
}

/// `GET/PUT/DELETE v1/me/favourites/moment/:id`: the answer of a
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
