import 'package:comics_search/src/domain/api/comics_search_api.dart';
import 'package:comics_search/src/domain/model/issue.dart';
import 'package:comics_search/src/domain/model/issue_facets.dart';
import 'package:comics_search/src/domain/model/issue_mapper.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_api_client/mc_api_client.dart';
import 'package:mc_api_errors/mc_api_errors.dart';
import 'package:mc_paging/mc_paging.dart';
import 'package:mc_prelude/mc_prelude.dart';

/// Pages of matching issues as values, never exceptions. Stateless
/// (Tide): which query and facets are on screen live in the bloc.
@injectable
class ComicsSearchRepository {
  const ComicsSearchRepository(this._api);

  final ComicsSearchApi _api;

  Future<Result<Page<Issue>, ApiFailure>> fetchPage(
    IssuesSearchQuery query,
  ) => apiCall(
    () async => (await _api.getPage(
      prefix: query.prefix,
      orderBy: query.facets.sort.wireName,
      offset: query.offset,
      limit: query.limit,
    )).toDomain(),
  );
}
