// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:freezed_annotation/freezed_annotation.dart';

part 'team_dto.freezed.dart';
part 'team_dto.g.dart';

/// One team as `GET /v1/teams` sends it (`mcgen fixtures`, resource teams).
@Freezed(fromJson: true, toJson: true)
abstract class TeamDto with _$TeamDto {
  @JsonSerializable(explicitToJson: true)
  const factory TeamDto({
    required int id,
    required String name,
    required TeamEmblemDto emblem,
    required String base,
    required int founded,
    required int memberCount,
    required bool active,
  }) = _TeamDto;

  factory TeamDto.fromJson(Map<String, dynamic> json) =>
      _$TeamDtoFromJson(json);
}

/// The emblem as the backend sends it.
@Freezed(fromJson: true, toJson: true)
abstract class TeamEmblemDto with _$TeamEmblemDto {
  const factory TeamEmblemDto({required String path, required String variant}) =
      _TeamEmblemDto;

  factory TeamEmblemDto.fromJson(Map<String, dynamic> json) =>
      _$TeamEmblemDtoFromJson(json);
}
