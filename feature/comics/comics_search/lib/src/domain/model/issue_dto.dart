import 'package:freezed_annotation/freezed_annotation.dart';

part 'issue_dto.freezed.dart';
part 'issue_dto.g.dart';

/// A issue summary as the list endpoint sends it (CONTRACT.md of
/// `mc_fixtures_comics`).
///
/// The JSON flags are spelled out (R30): under the Bazel shim a bare
/// `@freezed` silently loses its JSON (F-0025).
@Freezed(fromJson: true, toJson: true)
abstract class IssueDto with _$IssueDto {
  @JsonSerializable(explicitToJson: true)
  const factory IssueDto({
    required int id,
    required String title,
    required IssueCoverDto cover,
  }) = _IssueDto;

  factory IssueDto.fromJson(Map<String, dynamic> json) =>
      _$IssueDtoFromJson(json);
}

/// An image: a path plus its variant's wire name.
@Freezed(fromJson: true, toJson: true)
abstract class IssueCoverDto with _$IssueCoverDto {
  const factory IssueCoverDto({required String path, required String variant}) =
      _IssueCoverDto;

  factory IssueCoverDto.fromJson(Map<String, dynamic> json) =>
      _$IssueCoverDtoFromJson(json);
}
