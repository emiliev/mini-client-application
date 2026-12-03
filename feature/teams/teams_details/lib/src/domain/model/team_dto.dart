import 'package:freezed_annotation/freezed_annotation.dart';

part 'team_dto.freezed.dart';
part 'team_dto.g.dart';

/// One team as `GET /v1/teams/:id` sends it (`mcgen fixtures`, resource teams), as the page reads it.
@Freezed(fromJson: true, toJson: true)
abstract class TeamDto with _$TeamDto {
  const factory TeamDto({
    required int id,
    required String name,
    required String base,
    required int founded,
    required int memberCount,
    required bool active,
  }) = _TeamDto;

  factory TeamDto.fromJson(Map<String, dynamic> json) =>
      _$TeamDtoFromJson(json);
}

/// `GET/PUT/DELETE v1/me/favourites/team/:id`: the answer of a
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
