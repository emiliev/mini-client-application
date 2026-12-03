import 'package:freezed_annotation/freezed_annotation.dart';

part 'avatar_dto.freezed.dart';
part 'avatar_dto.g.dart';

/// One avatar as `GET /v1/avatars/:id` sends it (`mcgen fixtures`, resource avatars), as the page reads it.
@Freezed(fromJson: true, toJson: true)
abstract class AvatarDto with _$AvatarDto {
  const factory AvatarDto({
    required int id,
    required String name,
    required bool animated,
  }) = _AvatarDto;

  factory AvatarDto.fromJson(Map<String, dynamic> json) =>
      _$AvatarDtoFromJson(json);
}

/// `GET/PUT/DELETE v1/me/favourites/avatar/:id`: the answer of a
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
