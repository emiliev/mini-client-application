// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:freezed_annotation/freezed_annotation.dart';

part 'volume_dto.freezed.dart';
part 'volume_dto.g.dart';

/// One volume as `GET /v1/volumes` sends it (`mcgen fixtures`, resource volumes).
@Freezed(fromJson: true, toJson: true)
abstract class VolumeDto with _$VolumeDto {
  @JsonSerializable(explicitToJson: true)
  const factory VolumeDto({
    required int id,
    required String title,
    required VolumeCoverDto cover,
    required String condition,
    required bool offline,
    required int valueCents,
  }) = _VolumeDto;

  factory VolumeDto.fromJson(Map<String, dynamic> json) =>
      _$VolumeDtoFromJson(json);
}

/// The cover as the backend sends it.
@Freezed(fromJson: true, toJson: true)
abstract class VolumeCoverDto with _$VolumeCoverDto {
  const factory VolumeCoverDto({
    required String path,
    required String variant,
  }) = _VolumeCoverDto;

  factory VolumeCoverDto.fromJson(Map<String, dynamic> json) =>
      _$VolumeCoverDtoFromJson(json);
}
