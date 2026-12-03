import 'package:injectable/injectable.dart';
import 'package:mc_api_client/mc_api_client.dart';
import 'package:mc_api_errors/mc_api_errors.dart';
import 'package:mc_paging/mc_paging.dart';
import 'package:mc_prelude/mc_prelude.dart';
import 'package:series_search/src/domain/api/series_search_api.dart';
import 'package:series_search/src/domain/model/run.dart';
import 'package:series_search/src/domain/model/run_facets.dart';
import 'package:series_search/src/domain/model/run_mapper.dart';

/// Pages of matching runs as values, never exceptions. Stateless
/// (Tide): which query and facets are on screen live in the bloc.
@injectable
class SeriesSearchRepository {
  const SeriesSearchRepository(this._api);

  final SeriesSearchApi _api;

  Future<Result<Page<Run>, ApiFailure>> fetchPage(
    RunsSearchQuery query,
  ) => apiCall(
    () async => (await _api.getPage(
      prefix: query.prefix,
      orderBy: query.facets.sort.wireName,
      offset: query.offset,
      limit: query.limit,
    )).toDomain(),
  );
}
