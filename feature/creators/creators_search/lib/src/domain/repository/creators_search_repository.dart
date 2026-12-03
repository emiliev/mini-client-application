import 'package:creators_search/src/domain/api/creators_search_api.dart';
import 'package:creators_search/src/domain/model/creator.dart';
import 'package:creators_search/src/domain/model/creator_facets.dart';
import 'package:creators_search/src/domain/model/creator_mapper.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_api_client/mc_api_client.dart';
import 'package:mc_api_errors/mc_api_errors.dart';
import 'package:mc_paging/mc_paging.dart';
import 'package:mc_prelude/mc_prelude.dart';

/// Pages of matching creators as values, never exceptions. Stateless
/// (Tide): which query and facets are on screen live in the bloc.
@injectable
class CreatorsSearchRepository {
  const CreatorsSearchRepository(this._api);

  final CreatorsSearchApi _api;

  Future<Result<Page<Creator>, ApiFailure>> fetchPage(
    CreatorsSearchQuery query,
  ) => apiCall(
    () async => (await _api.getPage(
      prefix: query.prefix,
      orderBy: query.facets.sort.wireName,
      offset: query.offset,
      limit: query.limit,
    )).toDomain(),
  );
}
