// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:mc_api_client/mc_api_client.dart';
import 'package:mc_media/mc_media.dart';
import 'package:mc_paging/mc_paging.dart';
import 'package:stories_arcs/src/domain/model/arc.dart';
import 'package:stories_arcs/src/domain/model/arc_dto.dart';
import 'package:stories_arcs/src/domain/model/arc_id.dart';

/// Wire to domain.
extension ArcDtoMapper on ArcDto {
  Arc toDomain() => Arc(id: ArcId(id), name: name, banner: banner.toDomain());
}

extension ArcBannerDtoMapper on ArcBannerDto {
  ApiImage toDomain() =>
      ApiImage(path: path, variant: ImageVariant.fromWire(variant));
}

/// The envelope as the paging kit's [Page].
extension ArcPageMapper on ApiPage<ArcDto> {
  Page<Arc> toDomain() => Page(
    offset: offset,
    limit: limit,
    total: total,
    results: [for (final dto in results) dto.toDomain()],
  );
}
