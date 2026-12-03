// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:library_collections/src/domain/model/volume.dart';
import 'package:library_collections/src/domain/model/volume_dto.dart';
import 'package:library_collections/src/domain/model/volume_id.dart';
import 'package:mc_api_client/mc_api_client.dart';
import 'package:mc_media/mc_media.dart';
import 'package:mc_paging/mc_paging.dart';

/// Wire to domain.
extension VolumeDtoMapper on VolumeDto {
  Volume toDomain() =>
      Volume(id: VolumeId(id), title: title, cover: cover.toDomain());
}

extension VolumeCoverDtoMapper on VolumeCoverDto {
  ApiImage toDomain() =>
      ApiImage(path: path, variant: ImageVariant.fromWire(variant));
}

/// The envelope as the paging kit's [Page].
extension VolumePageMapper on ApiPage<VolumeDto> {
  Page<Volume> toDomain() => Page(
    offset: offset,
    limit: limit,
    total: total,
    results: [for (final dto in results) dto.toDomain()],
  );
}
