// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:mc_api_client/mc_api_client.dart';
import 'package:mc_media/mc_media.dart';
import 'package:mc_paging/mc_paging.dart';
import 'package:teams_list/src/domain/model/team.dart';
import 'package:teams_list/src/domain/model/team_dto.dart';
import 'package:teams_list/src/domain/model/team_id.dart';

/// Wire to domain.
extension TeamDtoMapper on TeamDto {
  Team toDomain() =>
      Team(id: TeamId(id), name: name, emblem: emblem.toDomain());
}

extension TeamEmblemDtoMapper on TeamEmblemDto {
  ApiImage toDomain() =>
      ApiImage(path: path, variant: ImageVariant.fromWire(variant));
}

/// The envelope as the paging kit's [Page].
extension TeamPageMapper on ApiPage<TeamDto> {
  Page<Team> toDomain() => Page(
    offset: offset,
    limit: limit,
    total: total,
    results: [for (final dto in results) dto.toDomain()],
  );
}
