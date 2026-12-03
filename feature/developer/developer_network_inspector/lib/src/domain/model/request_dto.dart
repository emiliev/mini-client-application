// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:freezed_annotation/freezed_annotation.dart';

part 'request_dto.freezed.dart';
part 'request_dto.g.dart';

/// One request as `GET /v1/requests` sends it (`mcgen fixtures`, resource requests).
@Freezed(fromJson: true, toJson: true)
abstract class RequestDto with _$RequestDto {
  @JsonSerializable(explicitToJson: true)
  const factory RequestDto({
    required int id,
    required String name,
    required RequestIconDto icon,
    required int status,
    required int millis,
  }) = _RequestDto;

  factory RequestDto.fromJson(Map<String, dynamic> json) =>
      _$RequestDtoFromJson(json);
}

/// The icon as the backend sends it.
@Freezed(fromJson: true, toJson: true)
abstract class RequestIconDto with _$RequestIconDto {
  const factory RequestIconDto({
    required String path,
    required String variant,
  }) = _RequestIconDto;

  factory RequestIconDto.fromJson(Map<String, dynamic> json) =>
      _$RequestIconDtoFromJson(json);
}
