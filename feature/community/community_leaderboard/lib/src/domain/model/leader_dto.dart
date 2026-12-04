// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:freezed_annotation/freezed_annotation.dart';

part 'leader_dto.freezed.dart';
part 'leader_dto.g.dart';

/// One leader as `GET /v1/leaders` sends it (`mcgen fixtures`, resource leaders).
@Freezed(fromJson: true, toJson: true)
abstract class LeaderDto with _$LeaderDto {
  @JsonSerializable(explicitToJson: true)
  const factory LeaderDto({
    required int id,
    required String handle,
    required LeaderAvatarDto avatar,
    required int points,
    required int streakDays,
    required bool moderator,
  }) = _LeaderDto;

  factory LeaderDto.fromJson(Map<String, dynamic> json) =>
      _$LeaderDtoFromJson(json);
}

/// The avatar as the backend sends it.
@Freezed(fromJson: true, toJson: true)
abstract class LeaderAvatarDto with _$LeaderAvatarDto {
  const factory LeaderAvatarDto({
    required String path,
    required String variant,
  }) = _LeaderAvatarDto;

  factory LeaderAvatarDto.fromJson(Map<String, dynamic> json) =>
      _$LeaderAvatarDtoFromJson(json);
}
