// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:mc_api_client/mc_api_client.dart';
import 'package:mc_media/mc_media.dart';
import 'package:mc_paging/mc_paging.dart';
import 'package:profile_achievements/src/domain/model/achievement.dart';
import 'package:profile_achievements/src/domain/model/achievement_dto.dart';
import 'package:profile_achievements/src/domain/model/achievement_id.dart';

/// Wire to domain.
extension AchievementDtoMapper on AchievementDto {
  Achievement toDomain() =>
      Achievement(id: AchievementId(id), name: name, badge: badge.toDomain());
}

extension AchievementBadgeDtoMapper on AchievementBadgeDto {
  ApiImage toDomain() =>
      ApiImage(path: path, variant: ImageVariant.fromWire(variant));
}

/// The envelope as the paging kit's [Page].
extension AchievementPageMapper on ApiPage<AchievementDto> {
  Page<Achievement> toDomain() => Page(
    offset: offset,
    limit: limit,
    total: total,
    results: [for (final dto in results) dto.toDomain()],
  );
}
