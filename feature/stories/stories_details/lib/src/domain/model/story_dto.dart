import 'package:freezed_annotation/freezed_annotation.dart';

part 'story_dto.freezed.dart';
part 'story_dto.g.dart';

/// One story as `GET /v1/stories/:id` sends it (`mcgen fixtures`, resource stories), as the page reads it.
@Freezed(fromJson: true, toJson: true)
abstract class StoryDto with _$StoryDto {
  const factory StoryDto({
    required int id,
    required String title,
    required int parts,
    required int startIssue,
    required String tone,
  }) = _StoryDto;

  factory StoryDto.fromJson(Map<String, dynamic> json) =>
      _$StoryDtoFromJson(json);
}

/// `GET/PUT/DELETE v1/me/favourites/story/:id`: the answer of a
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
