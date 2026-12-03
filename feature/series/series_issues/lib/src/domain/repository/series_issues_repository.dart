// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:injectable/injectable.dart';
import 'package:mc_api_client/mc_api_client.dart';
import 'package:mc_api_errors/mc_api_errors.dart';
import 'package:mc_paging/mc_paging.dart';
import 'package:mc_prelude/mc_prelude.dart';
import 'package:series_issues/src/domain/api/series_issues_api.dart';
import 'package:series_issues/src/domain/model/issue.dart';
import 'package:series_issues/src/domain/model/issue_mapper.dart';
import 'package:series_issues/src/domain/model/issues_query.dart';

/// Pages of issues as values, never exceptions. Stateless (Tide): what
/// the user selected lives in the flow state, not here.
@injectable
class SeriesIssuesRepository {
  const SeriesIssuesRepository(this._api);

  final SeriesIssuesApi _api;

  Future<Result<Page<Issue>, ApiFailure>> fetchPage(IssuesQuery q) => apiCall(
    () async => (await _api.getIssues(
      offset: q.offset,
      limit: q.limit,
    )).toDomain(),
  );
}
