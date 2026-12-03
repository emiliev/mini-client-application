// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:freezed_annotation/freezed_annotation.dart';

part 'event_dto.freezed.dart';
part 'event_dto.g.dart';

/// One event as `GET /v1/events` sends it (`mcgen fixtures`, resource events).
@Freezed(fromJson: true, toJson: true)
abstract class EventDto with _$EventDto {
  @JsonSerializable(explicitToJson: true)
  const factory EventDto({
    required int id,
    required String name,
    required EventBannerDto banner,
    required int year,
    required int issues,
    required int tieIns,
    required bool concluded,
  }) = _EventDto;

  factory EventDto.fromJson(Map<String, dynamic> json) =>
      _$EventDtoFromJson(json);
}

/// The banner as the backend sends it.
@Freezed(fromJson: true, toJson: true)
abstract class EventBannerDto with _$EventBannerDto {
  const factory EventBannerDto({
    required String path,
    required String variant,
  }) = _EventBannerDto;

  factory EventBannerDto.fromJson(Map<String, dynamic> json) =>
      _$EventBannerDtoFromJson(json);
}
