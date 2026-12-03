// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:freezed_annotation/freezed_annotation.dart';

part 'creator_dto.freezed.dart';
part 'creator_dto.g.dart';

/// One creator as `GET /v1/creators` sends it (`mcgen fixtures`, resource creators).
@Freezed(fromJson: true, toJson: true)
abstract class CreatorDto with _$CreatorDto {
  @JsonSerializable(explicitToJson: true)
  const factory CreatorDto({
    required int id,
    required String name,
    required CreatorPortraitDto portrait,
    required String role,
    required int firstCredit,
    required int works,
  }) = _CreatorDto;

  factory CreatorDto.fromJson(Map<String, dynamic> json) =>
      _$CreatorDtoFromJson(json);
}

/// The portrait as the backend sends it.
@Freezed(fromJson: true, toJson: true)
abstract class CreatorPortraitDto with _$CreatorPortraitDto {
  const factory CreatorPortraitDto({
    required String path,
    required String variant,
  }) = _CreatorPortraitDto;

  factory CreatorPortraitDto.fromJson(Map<String, dynamic> json) =>
      _$CreatorPortraitDtoFromJson(json);
}
