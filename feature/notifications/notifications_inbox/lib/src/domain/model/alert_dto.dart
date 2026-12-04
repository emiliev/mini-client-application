// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:freezed_annotation/freezed_annotation.dart';

part 'alert_dto.freezed.dart';
part 'alert_dto.g.dart';

/// One alert as `GET /v1/alerts` sends it (`mcgen fixtures`, resource alerts).
@Freezed(fromJson: true, toJson: true)
abstract class AlertDto with _$AlertDto {
  @JsonSerializable(explicitToJson: true)
  const factory AlertDto({
    required int id,
    required String headline,
    required AlertIconDto icon,
    required String topic,
    required int ageHours,
    required bool read,
  }) = _AlertDto;

  factory AlertDto.fromJson(Map<String, dynamic> json) =>
      _$AlertDtoFromJson(json);
}

/// The icon as the backend sends it.
@Freezed(fromJson: true, toJson: true)
abstract class AlertIconDto with _$AlertIconDto {
  const factory AlertIconDto({required String path, required String variant}) =
      _AlertIconDto;

  factory AlertIconDto.fromJson(Map<String, dynamic> json) =>
      _$AlertIconDtoFromJson(json);
}
