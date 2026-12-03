// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:freezed_annotation/freezed_annotation.dart';

part 'issue_dto.freezed.dart';
part 'issue_dto.g.dart';

/// One issue as `GET /v1/issues` sends it (`mcgen fixtures`, resource issues).
@Freezed(fromJson: true, toJson: true)
abstract class IssueDto with _$IssueDto {
  @JsonSerializable(explicitToJson: true)
  const factory IssueDto({
    required int id,
    required String title,
    required IssueCoverDto cover,
    required String format,
    required int pages,
    required int year,
    required int variantCovers,
  }) = _IssueDto;

  factory IssueDto.fromJson(Map<String, dynamic> json) =>
      _$IssueDtoFromJson(json);
}

/// The cover as the backend sends it.
@Freezed(fromJson: true, toJson: true)
abstract class IssueCoverDto with _$IssueCoverDto {
  const factory IssueCoverDto({required String path, required String variant}) =
      _IssueCoverDto;

  factory IssueCoverDto.fromJson(Map<String, dynamic> json) =>
      _$IssueCoverDtoFromJson(json);
}
