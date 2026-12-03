// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:freezed_annotation/freezed_annotation.dart';

part 'release_dto.freezed.dart';
part 'release_dto.g.dart';

/// One release as `GET /v1/releases` sends it (`mcgen fixtures`, resource releases).
@Freezed(fromJson: true, toJson: true)
abstract class ReleaseDto with _$ReleaseDto {
  @JsonSerializable(explicitToJson: true)
  const factory ReleaseDto({
    required int id,
    required String title,
    required ReleaseBannerDto banner,
    required int issues,
    required int year,
    required bool highlighted,
  }) = _ReleaseDto;

  factory ReleaseDto.fromJson(Map<String, dynamic> json) =>
      _$ReleaseDtoFromJson(json);
}

/// The banner as the backend sends it.
@Freezed(fromJson: true, toJson: true)
abstract class ReleaseBannerDto with _$ReleaseBannerDto {
  const factory ReleaseBannerDto({
    required String path,
    required String variant,
  }) = _ReleaseBannerDto;

  factory ReleaseBannerDto.fromJson(Map<String, dynamic> json) =>
      _$ReleaseBannerDtoFromJson(json);
}
