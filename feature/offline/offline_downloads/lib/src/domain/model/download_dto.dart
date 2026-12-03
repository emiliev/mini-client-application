// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:freezed_annotation/freezed_annotation.dart';

part 'download_dto.freezed.dart';
part 'download_dto.g.dart';

/// One download as `GET /v1/downloads` sends it (`mcgen fixtures`, resource downloads).
@Freezed(fromJson: true, toJson: true)
abstract class DownloadDto with _$DownloadDto {
  @JsonSerializable(explicitToJson: true)
  const factory DownloadDto({
    required int id,
    required String title,
    required DownloadCoverDto cover,
    required int sizeMb,
    required int expiresInDays,
  }) = _DownloadDto;

  factory DownloadDto.fromJson(Map<String, dynamic> json) =>
      _$DownloadDtoFromJson(json);
}

/// The cover as the backend sends it.
@Freezed(fromJson: true, toJson: true)
abstract class DownloadCoverDto with _$DownloadCoverDto {
  const factory DownloadCoverDto({
    required String path,
    required String variant,
  }) = _DownloadCoverDto;

  factory DownloadCoverDto.fromJson(Map<String, dynamic> json) =>
      _$DownloadCoverDtoFromJson(json);
}
