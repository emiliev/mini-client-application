// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:injectable/injectable.dart';
import 'package:library_reading_lists/src/domain/api/library_reading_lists_api.dart';
import 'package:library_reading_lists/src/domain/model/shelf.dart';
import 'package:library_reading_lists/src/domain/model/shelf_mapper.dart';
import 'package:library_reading_lists/src/domain/model/shelves_query.dart';
import 'package:mc_api_client/mc_api_client.dart';
import 'package:mc_api_errors/mc_api_errors.dart';
import 'package:mc_paging/mc_paging.dart';
import 'package:mc_prelude/mc_prelude.dart';

/// Pages of shelves as values, never exceptions. Stateless (Tide): what
/// the user selected lives in the flow state, not here.
@injectable
class LibraryReadingListsRepository {
  const LibraryReadingListsRepository(this._api);

  final LibraryReadingListsApi _api;

  Future<Result<Page<Shelf>, ApiFailure>> fetchPage(ShelvesQuery q) => apiCall(
    () async => (await _api.getShelves(
      offset: q.offset,
      limit: q.limit,
    )).toDomain(),
  );
}
