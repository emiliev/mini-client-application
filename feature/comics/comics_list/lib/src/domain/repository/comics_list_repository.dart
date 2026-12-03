// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:comics_list/src/domain/api/comics_list_api.dart';
import 'package:comics_list/src/domain/model/issue.dart';
import 'package:comics_list/src/domain/model/issue_mapper.dart';
import 'package:comics_list/src/domain/model/issues_query.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_api_client/mc_api_client.dart';
import 'package:mc_api_errors/mc_api_errors.dart';
import 'package:mc_paging/mc_paging.dart';
import 'package:mc_prelude/mc_prelude.dart';

/// Pages of issues as values, never exceptions. Stateless (Tide): what
/// the user selected lives in the flow state, not here.
@injectable
class ComicsListRepository {
  const ComicsListRepository(this._api);

  final ComicsListApi _api;

  Future<Result<Page<Issue>, ApiFailure>> fetchPage(IssuesQuery q) => apiCall(
    () async => (await _api.getIssues(
      offset: q.offset,
      limit: q.limit,
    )).toDomain(),
  );
}
