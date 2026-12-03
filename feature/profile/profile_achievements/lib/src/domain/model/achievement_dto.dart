// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:freezed_annotation/freezed_annotation.dart';

part 'achievement_dto.freezed.dart';
part 'achievement_dto.g.dart';

/// One achievement as `GET /v1/achievements` sends it (`mcgen fixtures`, resource achievements).
@Freezed(fromJson: true, toJson: true)
abstract class AchievementDto with _$AchievementDto {
  @JsonSerializable(explicitToJson: true)
  const factory AchievementDto({
    required int id,
    required String name,
    required AchievementBadgeDto badge,
    required int earnedBy,
    required bool secret,
  }) = _AchievementDto;

  factory AchievementDto.fromJson(Map<String, dynamic> json) =>
      _$AchievementDtoFromJson(json);
}

/// The badge as the backend sends it.
@Freezed(fromJson: true, toJson: true)
abstract class AchievementBadgeDto with _$AchievementBadgeDto {
  const factory AchievementBadgeDto({
    required String path,
    required String variant,
  }) = _AchievementBadgeDto;

  factory AchievementBadgeDto.fromJson(Map<String, dynamic> json) =>
      _$AchievementBadgeDtoFromJson(json);
}
