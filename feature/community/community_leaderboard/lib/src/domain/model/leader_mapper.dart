// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:community_leaderboard/src/domain/model/leader.dart';
import 'package:community_leaderboard/src/domain/model/leader_dto.dart';
import 'package:community_leaderboard/src/domain/model/leader_id.dart';
import 'package:mc_api_client/mc_api_client.dart';
import 'package:mc_media/mc_media.dart';
import 'package:mc_paging/mc_paging.dart';

/// Wire to domain.
extension LeaderDtoMapper on LeaderDto {
  Leader toDomain() =>
      Leader(id: LeaderId(id), handle: handle, avatar: avatar.toDomain());
}

extension LeaderAvatarDtoMapper on LeaderAvatarDto {
  ApiImage toDomain() =>
      ApiImage(path: path, variant: ImageVariant.fromWire(variant));
}

/// The envelope as the paging kit's [Page].
extension LeaderPageMapper on ApiPage<LeaderDto> {
  Page<Leader> toDomain() => Page(
    offset: offset,
    limit: limit,
    total: total,
    results: [for (final dto in results) dto.toDomain()],
  );
}
