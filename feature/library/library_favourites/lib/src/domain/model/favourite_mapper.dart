// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:library_favourites/src/domain/model/favourite.dart';
import 'package:library_favourites/src/domain/model/favourite_dto.dart';
import 'package:library_favourites/src/domain/model/favourite_id.dart';
import 'package:mc_api_client/mc_api_client.dart';
import 'package:mc_media/mc_media.dart';
import 'package:mc_paging/mc_paging.dart';

/// Wire to domain.
extension FavouriteDtoMapper on FavouriteDto {
  Favourite toDomain() =>
      Favourite(id: FavouriteId(id), title: title, cover: cover.toDomain());
}

extension FavouriteCoverDtoMapper on FavouriteCoverDto {
  ApiImage toDomain() =>
      ApiImage(path: path, variant: ImageVariant.fromWire(variant));
}

/// The envelope as the paging kit's [Page].
extension FavouritePageMapper on ApiPage<FavouriteDto> {
  Page<Favourite> toDomain() => Page(
    offset: offset,
    limit: limit,
    total: total,
    results: [for (final dto in results) dto.toDomain()],
  );
}
