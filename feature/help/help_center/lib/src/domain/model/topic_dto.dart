import 'package:freezed_annotation/freezed_annotation.dart';

part 'topic_dto.freezed.dart';
part 'topic_dto.g.dart';

/// A topic summary as the list endpoint sends it (CONTRACT.md of
/// `mc_fixtures_editorial`).
///
/// The JSON flags are spelled out (R30): under the Bazel shim a bare
/// `@freezed` silently loses its JSON (F-0025).
@Freezed(fromJson: true, toJson: true)
abstract class TopicDto with _$TopicDto {
  @JsonSerializable(explicitToJson: true)
  const factory TopicDto({
    required int id,
    required String title,
    required TopicPictureDto picture,
  }) = _TopicDto;

  factory TopicDto.fromJson(Map<String, dynamic> json) =>
      _$TopicDtoFromJson(json);
}

/// An image: a path plus its variant's wire name.
@Freezed(fromJson: true, toJson: true)
abstract class TopicPictureDto with _$TopicPictureDto {
  const factory TopicPictureDto({
    required String path,
    required String variant,
  }) = _TopicPictureDto;

  factory TopicPictureDto.fromJson(Map<String, dynamic> json) =>
      _$TopicPictureDtoFromJson(json);
}
