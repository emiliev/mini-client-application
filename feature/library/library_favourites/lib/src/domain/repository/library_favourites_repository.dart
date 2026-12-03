// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:injectable/injectable.dart';
import 'package:library_favourites/src/domain/api/library_favourites_api.dart';
import 'package:library_favourites/src/domain/model/favourite.dart';
import 'package:library_favourites/src/domain/model/favourite_mapper.dart';
import 'package:library_favourites/src/domain/model/favourites_query.dart';
import 'package:mc_api_client/mc_api_client.dart';
import 'package:mc_api_errors/mc_api_errors.dart';
import 'package:mc_paging/mc_paging.dart';
import 'package:mc_prelude/mc_prelude.dart';

/// Pages of favourites as values, never exceptions. Stateless (Tide): what
/// the user selected lives in the flow state, not here.
@injectable
class LibraryFavouritesRepository {
  const LibraryFavouritesRepository(this._api);

  final LibraryFavouritesApi _api;

  Future<Result<Page<Favourite>, ApiFailure>> fetchPage(FavouritesQuery q) =>
      apiCall(
        () async => (await _api.getFavourites(
          offset: q.offset,
          limit: q.limit,
        )).toDomain(),
      );
}
