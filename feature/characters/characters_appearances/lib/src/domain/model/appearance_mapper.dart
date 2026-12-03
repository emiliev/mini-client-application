// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:characters_appearances/src/domain/model/appearance.dart';
import 'package:characters_appearances/src/domain/model/appearance_dto.dart';
import 'package:characters_appearances/src/domain/model/appearance_id.dart';
import 'package:mc_api_client/mc_api_client.dart';
import 'package:mc_media/mc_media.dart';
import 'package:mc_paging/mc_paging.dart';

/// Wire to domain.
extension AppearanceDtoMapper on AppearanceDto {
  Appearance toDomain() =>
      Appearance(id: AppearanceId(id), title: title, cover: cover.toDomain());
}

extension AppearanceCoverDtoMapper on AppearanceCoverDto {
  ApiImage toDomain() =>
      ApiImage(path: path, variant: ImageVariant.fromWire(variant));
}

/// The envelope as the paging kit's [Page].
extension AppearancePageMapper on ApiPage<AppearanceDto> {
  Page<Appearance> toDomain() => Page(
    offset: offset,
    limit: limit,
    total: total,
    results: [for (final dto in results) dto.toDomain()],
  );
}
