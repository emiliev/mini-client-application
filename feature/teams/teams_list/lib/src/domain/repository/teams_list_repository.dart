// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:injectable/injectable.dart';
import 'package:mc_api_client/mc_api_client.dart';
import 'package:mc_api_errors/mc_api_errors.dart';
import 'package:mc_paging/mc_paging.dart';
import 'package:mc_prelude/mc_prelude.dart';
import 'package:teams_list/src/domain/api/teams_list_api.dart';
import 'package:teams_list/src/domain/model/team.dart';
import 'package:teams_list/src/domain/model/team_mapper.dart';
import 'package:teams_list/src/domain/model/teams_query.dart';

/// Pages of teams as values, never exceptions. Stateless (Tide): what
/// the user selected lives in the flow state, not here.
@injectable
class TeamsListRepository {
  const TeamsListRepository(this._api);

  final TeamsListApi _api;

  Future<Result<Page<Team>, ApiFailure>> fetchPage(TeamsQuery q) => apiCall(
    () async => (await _api.getTeams(
      offset: q.offset,
      limit: q.limit,
    )).toDomain(),
  );
}
