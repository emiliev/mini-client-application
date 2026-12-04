// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:freezed_annotation/freezed_annotation.dart';

part 'run_dto.freezed.dart';
part 'run_dto.g.dart';

/// One run as `GET /v1/runs` sends it (`mcgen fixtures`, resource runs).
@Freezed(fromJson: true, toJson: true)
abstract class RunDto with _$RunDto {
  @JsonSerializable(explicitToJson: true)
  const factory RunDto({
    required int id,
    required String title,
    required RunCoverDto cover,
    required String status,
    required int issueCount,
    required int startYear,
  }) = _RunDto;

  factory RunDto.fromJson(Map<String, dynamic> json) => _$RunDtoFromJson(json);
}

/// The cover as the backend sends it.
@Freezed(fromJson: true, toJson: true)
abstract class RunCoverDto with _$RunCoverDto {
  const factory RunCoverDto({required String path, required String variant}) =
      _RunCoverDto;

  factory RunCoverDto.fromJson(Map<String, dynamic> json) =>
      _$RunCoverDtoFromJson(json);
}
