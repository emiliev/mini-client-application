import 'package:freezed_annotation/freezed_annotation.dart';

part 'story_dto.freezed.dart';
part 'story_dto.g.dart';

/// A story summary as the list endpoint sends it (CONTRACT.md of
/// `mc_fixtures_comics`).
///
/// The JSON flags are spelled out (R30): under the Bazel shim a bare
/// `@freezed` silently loses its JSON (F-0025).
@Freezed(fromJson: true, toJson: true)
abstract class StoryDto with _$StoryDto {
  @JsonSerializable(explicitToJson: true)
  const factory StoryDto({
    required int id,
    required String title,
    required StoryCoverDto cover,
  }) = _StoryDto;

  factory StoryDto.fromJson(Map<String, dynamic> json) =>
      _$StoryDtoFromJson(json);
}

/// An image: a path plus its variant's wire name.
@Freezed(fromJson: true, toJson: true)
abstract class StoryCoverDto with _$StoryCoverDto {
  const factory StoryCoverDto({required String path, required String variant}) =
      _StoryCoverDto;

  factory StoryCoverDto.fromJson(Map<String, dynamic> json) =>
      _$StoryCoverDtoFromJson(json);
}
