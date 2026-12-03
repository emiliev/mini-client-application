// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:injectable/injectable.dart';
import 'package:mc_api_client/mc_api_client.dart';
import 'package:mc_api_errors/mc_api_errors.dart';
import 'package:mc_paging/mc_paging.dart';
import 'package:mc_prelude/mc_prelude.dart';
import 'package:stories_arcs/src/domain/api/stories_arcs_api.dart';
import 'package:stories_arcs/src/domain/model/arc.dart';
import 'package:stories_arcs/src/domain/model/arc_mapper.dart';
import 'package:stories_arcs/src/domain/model/arcs_query.dart';

/// Pages of arcs as values, never exceptions. Stateless (Tide): what
/// the user selected lives in the flow state, not here.
@injectable
class StoriesArcsRepository {
  const StoriesArcsRepository(this._api);

  final StoriesArcsApi _api;

  Future<Result<Page<Arc>, ApiFailure>> fetchPage(ArcsQuery q) => apiCall(
    () async => (await _api.getArcs(
      offset: q.offset,
      limit: q.limit,
    )).toDomain(),
  );
}
