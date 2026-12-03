// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:comics_release_calendar/src/domain/model/release.dart';
import 'package:comics_release_calendar/src/domain/model/release_dto.dart';
import 'package:comics_release_calendar/src/domain/model/release_id.dart';
import 'package:mc_api_client/mc_api_client.dart';
import 'package:mc_media/mc_media.dart';
import 'package:mc_paging/mc_paging.dart';

/// Wire to domain.
extension ReleaseDtoMapper on ReleaseDto {
  Release toDomain() =>
      Release(id: ReleaseId(id), title: title, banner: banner.toDomain());
}

extension ReleaseBannerDtoMapper on ReleaseBannerDto {
  ApiImage toDomain() =>
      ApiImage(path: path, variant: ImageVariant.fromWire(variant));
}

/// The envelope as the paging kit's [Page].
extension ReleasePageMapper on ApiPage<ReleaseDto> {
  Page<Release> toDomain() => Page(
    offset: offset,
    limit: limit,
    total: total,
    results: [for (final dto in results) dto.toDomain()],
  );
}
