// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:discovery_recommendations/src/domain/api/discovery_recommendations_api.dart';
import 'package:discovery_recommendations/src/domain/model/run.dart';
import 'package:discovery_recommendations/src/domain/model/run_mapper.dart';
import 'package:discovery_recommendations/src/domain/model/runs_query.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_api_client/mc_api_client.dart';
import 'package:mc_api_errors/mc_api_errors.dart';
import 'package:mc_paging/mc_paging.dart';
import 'package:mc_prelude/mc_prelude.dart';

/// Pages of runs as values, never exceptions. Stateless (Tide): what
/// the user selected lives in the flow state, not here.
@injectable
class DiscoveryRecommendationsRepository {
  const DiscoveryRecommendationsRepository(this._api);

  final DiscoveryRecommendationsApi _api;

  Future<Result<Page<Run>, ApiFailure>> fetchPage(RunsQuery q) => apiCall(
    () async => (await _api.getRuns(
      offset: q.offset,
      limit: q.limit,
    )).toDomain(),
  );
}
