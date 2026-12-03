import 'package:freezed_annotation/freezed_annotation.dart';

part 'event_dto.freezed.dart';
part 'event_dto.g.dart';

/// A event summary as the list endpoint sends it (CONTRACT.md of
/// `mc_fixtures_events`).
///
/// The JSON flags are spelled out (R30): under the Bazel shim a bare
/// `@freezed` silently loses its JSON (F-0025).
@Freezed(fromJson: true, toJson: true)
abstract class EventDto with _$EventDto {
  @JsonSerializable(explicitToJson: true)
  const factory EventDto({
    required int id,
    required String name,
    required EventBannerDto banner,
  }) = _EventDto;

  factory EventDto.fromJson(Map<String, dynamic> json) =>
      _$EventDtoFromJson(json);
}

/// An image: a path plus its variant's wire name.
@Freezed(fromJson: true, toJson: true)
abstract class EventBannerDto with _$EventBannerDto {
  const factory EventBannerDto({
    required String path,
    required String variant,
  }) = _EventBannerDto;

  factory EventBannerDto.fromJson(Map<String, dynamic> json) =>
      _$EventBannerDtoFromJson(json);
}
