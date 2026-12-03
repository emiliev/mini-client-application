// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:freezed_annotation/freezed_annotation.dart';

part 'arc_dto.freezed.dart';
part 'arc_dto.g.dart';

/// One arc as `GET /v1/arcs` sends it (`mcgen fixtures`, resource arcs).
@Freezed(fromJson: true, toJson: true)
abstract class ArcDto with _$ArcDto {
  @JsonSerializable(explicitToJson: true)
  const factory ArcDto({
    required int id,
    required String name,
    required ArcBannerDto banner,
    required int issueSpan,
    required bool crossover,
  }) = _ArcDto;

  factory ArcDto.fromJson(Map<String, dynamic> json) => _$ArcDtoFromJson(json);
}

/// The banner as the backend sends it.
@Freezed(fromJson: true, toJson: true)
abstract class ArcBannerDto with _$ArcBannerDto {
  const factory ArcBannerDto({required String path, required String variant}) =
      _ArcBannerDto;

  factory ArcBannerDto.fromJson(Map<String, dynamic> json) =>
      _$ArcBannerDtoFromJson(json);
}
