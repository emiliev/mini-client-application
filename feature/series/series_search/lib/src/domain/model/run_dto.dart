import 'package:freezed_annotation/freezed_annotation.dart';

part 'run_dto.freezed.dart';
part 'run_dto.g.dart';

/// A run summary as the list endpoint sends it (CONTRACT.md of
/// `mc_fixtures_comics`).
///
/// The JSON flags are spelled out (R30): under the Bazel shim a bare
/// `@freezed` silently loses its JSON (F-0025).
@Freezed(fromJson: true, toJson: true)
abstract class RunDto with _$RunDto {
  @JsonSerializable(explicitToJson: true)
  const factory RunDto({
    required int id,
    required String title,
    required RunCoverDto cover,
  }) = _RunDto;

  factory RunDto.fromJson(Map<String, dynamic> json) => _$RunDtoFromJson(json);
}

/// An image: a path plus its variant's wire name.
@Freezed(fromJson: true, toJson: true)
abstract class RunCoverDto with _$RunCoverDto {
  const factory RunCoverDto({required String path, required String variant}) =
      _RunCoverDto;

  factory RunCoverDto.fromJson(Map<String, dynamic> json) =>
      _$RunCoverDtoFromJson(json);
}
