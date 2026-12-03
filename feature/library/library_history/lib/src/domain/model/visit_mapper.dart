// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:library_history/src/domain/model/visit.dart';
import 'package:library_history/src/domain/model/visit_dto.dart';
import 'package:library_history/src/domain/model/visit_id.dart';
import 'package:mc_api_client/mc_api_client.dart';
import 'package:mc_media/mc_media.dart';
import 'package:mc_paging/mc_paging.dart';

/// Wire to domain.
extension VisitDtoMapper on VisitDto {
  Visit toDomain() =>
      Visit(id: VisitId(id), title: title, picture: picture.toDomain());
}

extension VisitPictureDtoMapper on VisitPictureDto {
  ApiImage toDomain() =>
      ApiImage(path: path, variant: ImageVariant.fromWire(variant));
}

/// The envelope as the paging kit's [Page].
extension VisitPageMapper on ApiPage<VisitDto> {
  Page<Visit> toDomain() => Page(
    offset: offset,
    limit: limit,
    total: total,
    results: [for (final dto in results) dto.toDomain()],
  );
}
