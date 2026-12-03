// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:freezed_annotation/freezed_annotation.dart';

part 'location_dto.freezed.dart';
part 'location_dto.g.dart';

/// One location as `GET /v1/locations` sends it (`mcgen fixtures`, resource locations).
@Freezed(fromJson: true, toJson: true)
abstract class LocationDto with _$LocationDto {
  @JsonSerializable(explicitToJson: true)
  const factory LocationDto({
    required int id,
    required String name,
    required LocationPictureDto picture,
    required String region,
    required int residents,
    required bool hidden,
  }) = _LocationDto;

  factory LocationDto.fromJson(Map<String, dynamic> json) =>
      _$LocationDtoFromJson(json);
}

/// The picture as the backend sends it.
@Freezed(fromJson: true, toJson: true)
abstract class LocationPictureDto with _$LocationPictureDto {
  const factory LocationPictureDto({
    required String path,
    required String variant,
  }) = _LocationPictureDto;

  factory LocationPictureDto.fromJson(Map<String, dynamic> json) =>
      _$LocationPictureDtoFromJson(json);
}
