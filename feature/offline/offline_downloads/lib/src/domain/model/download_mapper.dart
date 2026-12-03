// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:mc_api_client/mc_api_client.dart';
import 'package:mc_media/mc_media.dart';
import 'package:mc_paging/mc_paging.dart';
import 'package:offline_downloads/src/domain/model/download.dart';
import 'package:offline_downloads/src/domain/model/download_dto.dart';
import 'package:offline_downloads/src/domain/model/download_id.dart';

/// Wire to domain.
extension DownloadDtoMapper on DownloadDto {
  Download toDomain() =>
      Download(id: DownloadId(id), title: title, cover: cover.toDomain());
}

extension DownloadCoverDtoMapper on DownloadCoverDto {
  ApiImage toDomain() =>
      ApiImage(path: path, variant: ImageVariant.fromWire(variant));
}

/// The envelope as the paging kit's [Page].
extension DownloadPageMapper on ApiPage<DownloadDto> {
  Page<Download> toDomain() => Page(
    offset: offset,
    limit: limit,
    total: total,
    results: [for (final dto in results) dto.toDomain()],
  );
}
