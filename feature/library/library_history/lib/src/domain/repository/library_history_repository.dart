// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:injectable/injectable.dart';
import 'package:library_history/src/domain/api/library_history_api.dart';
import 'package:library_history/src/domain/model/visit.dart';
import 'package:library_history/src/domain/model/visit_mapper.dart';
import 'package:library_history/src/domain/model/visits_query.dart';
import 'package:mc_api_client/mc_api_client.dart';
import 'package:mc_api_errors/mc_api_errors.dart';
import 'package:mc_paging/mc_paging.dart';
import 'package:mc_prelude/mc_prelude.dart';

/// Pages of visits as values, never exceptions. Stateless (Tide): what
/// the user selected lives in the flow state, not here.
@injectable
class LibraryHistoryRepository {
  const LibraryHistoryRepository(this._api);

  final LibraryHistoryApi _api;

  Future<Result<Page<Visit>, ApiFailure>> fetchPage(VisitsQuery q) => apiCall(
    () async => (await _api.getVisits(
      offset: q.offset,
      limit: q.limit,
    )).toDomain(),
  );
}
