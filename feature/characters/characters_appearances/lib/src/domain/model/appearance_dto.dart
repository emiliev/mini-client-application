// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:freezed_annotation/freezed_annotation.dart';

part 'appearance_dto.freezed.dart';
part 'appearance_dto.g.dart';

/// One appearance as `GET /v1/appearances` sends it (`mcgen fixtures`, resource appearances).
@Freezed(fromJson: true, toJson: true)
abstract class AppearanceDto with _$AppearanceDto {
  @JsonSerializable(explicitToJson: true)
  const factory AppearanceDto({
    required int id,
    required String title,
    required AppearanceCoverDto cover,
    required String role,
    required int year,
    required int pages,
  }) = _AppearanceDto;

  factory AppearanceDto.fromJson(Map<String, dynamic> json) =>
      _$AppearanceDtoFromJson(json);
}

/// The cover as the backend sends it.
@Freezed(fromJson: true, toJson: true)
abstract class AppearanceCoverDto with _$AppearanceCoverDto {
  const factory AppearanceCoverDto({
    required String path,
    required String variant,
  }) = _AppearanceCoverDto;

  factory AppearanceCoverDto.fromJson(Map<String, dynamic> json) =>
      _$AppearanceCoverDtoFromJson(json);
}
