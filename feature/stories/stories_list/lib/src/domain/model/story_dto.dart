// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:freezed_annotation/freezed_annotation.dart';

part 'story_dto.freezed.dart';
part 'story_dto.g.dart';

/// One story as `GET /v1/stories` sends it (`mcgen fixtures`, resource stories).
@Freezed(fromJson: true, toJson: true)
abstract class StoryDto with _$StoryDto {
  @JsonSerializable(explicitToJson: true)
  const factory StoryDto({
    required int id,
    required String title,
    required StoryCoverDto cover,
    required int parts,
    required int startIssue,
    required String tone,
  }) = _StoryDto;

  factory StoryDto.fromJson(Map<String, dynamic> json) =>
      _$StoryDtoFromJson(json);
}

/// The cover as the backend sends it.
@Freezed(fromJson: true, toJson: true)
abstract class StoryCoverDto with _$StoryCoverDto {
  const factory StoryCoverDto({required String path, required String variant}) =
      _StoryCoverDto;

  factory StoryCoverDto.fromJson(Map<String, dynamic> json) =>
      _$StoryCoverDtoFromJson(json);
}
