// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:injectable/injectable.dart';
import 'package:mc_api_client/mc_api_client.dart';
import 'package:mc_api_errors/mc_api_errors.dart';
import 'package:mc_paging/mc_paging.dart';
import 'package:mc_prelude/mc_prelude.dart';
import 'package:series_list/src/domain/api/series_list_api.dart';
import 'package:series_list/src/domain/model/run.dart';
import 'package:series_list/src/domain/model/run_mapper.dart';
import 'package:series_list/src/domain/model/runs_query.dart';

/// Pages of runs as values, never exceptions. Stateless (Tide): what
/// the user selected lives in the flow state, not here.
@injectable
class SeriesListRepository {
  const SeriesListRepository(this._api);

  final SeriesListApi _api;

  Future<Result<Page<Run>, ApiFailure>> fetchPage(RunsQuery q) => apiCall(
    () async => (await _api.getRuns(
      offset: q.offset,
      limit: q.limit,
    )).toDomain(),
  );
}
