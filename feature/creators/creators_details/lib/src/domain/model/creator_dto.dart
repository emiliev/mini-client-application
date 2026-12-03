import 'package:freezed_annotation/freezed_annotation.dart';

part 'creator_dto.freezed.dart';
part 'creator_dto.g.dart';

/// One creator as `GET /v1/creators/:id` sends it (`mcgen fixtures`, resource creators), as the page reads it.
@Freezed(fromJson: true, toJson: true)
abstract class CreatorDto with _$CreatorDto {
  const factory CreatorDto({
    required int id,
    required String name,
    required String role,
    required int firstCredit,
    required int works,
  }) = _CreatorDto;

  factory CreatorDto.fromJson(Map<String, dynamic> json) =>
      _$CreatorDtoFromJson(json);
}

/// `GET/PUT/DELETE v1/me/favourites/creator/:id`: the answer of a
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
