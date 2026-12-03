import 'package:freezed_annotation/freezed_annotation.dart';

part 'creator_dto.freezed.dart';
part 'creator_dto.g.dart';

/// A creator summary as the list endpoint sends it (CONTRACT.md of
/// `mc_fixtures_comics`).
///
/// The JSON flags are spelled out (R30): under the Bazel shim a bare
/// `@freezed` silently loses its JSON (F-0025).
@Freezed(fromJson: true, toJson: true)
abstract class CreatorDto with _$CreatorDto {
  @JsonSerializable(explicitToJson: true)
  const factory CreatorDto({
    required int id,
    required String name,
    required CreatorPortraitDto portrait,
  }) = _CreatorDto;

  factory CreatorDto.fromJson(Map<String, dynamic> json) =>
      _$CreatorDtoFromJson(json);
}

/// An image: a path plus its variant's wire name.
@Freezed(fromJson: true, toJson: true)
abstract class CreatorPortraitDto with _$CreatorPortraitDto {
  const factory CreatorPortraitDto({
    required String path,
    required String variant,
  }) = _CreatorPortraitDto;

  factory CreatorPortraitDto.fromJson(Map<String, dynamic> json) =>
      _$CreatorPortraitDtoFromJson(json);
}
