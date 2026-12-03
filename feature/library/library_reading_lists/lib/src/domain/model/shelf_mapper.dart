// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:library_reading_lists/src/domain/model/shelf.dart';
import 'package:library_reading_lists/src/domain/model/shelf_dto.dart';
import 'package:library_reading_lists/src/domain/model/shelf_id.dart';
import 'package:mc_api_client/mc_api_client.dart';
import 'package:mc_media/mc_media.dart';
import 'package:mc_paging/mc_paging.dart';

/// Wire to domain.
extension ShelfDtoMapper on ShelfDto {
  Shelf toDomain() =>
      Shelf(id: ShelfId(id), name: name, cover: cover.toDomain());
}

extension ShelfCoverDtoMapper on ShelfCoverDto {
  ApiImage toDomain() =>
      ApiImage(path: path, variant: ImageVariant.fromWire(variant));
}

/// The envelope as the paging kit's [Page].
extension ShelfPageMapper on ApiPage<ShelfDto> {
  Page<Shelf> toDomain() => Page(
    offset: offset,
    limit: limit,
    total: total,
    results: [for (final dto in results) dto.toDomain()],
  );
}
