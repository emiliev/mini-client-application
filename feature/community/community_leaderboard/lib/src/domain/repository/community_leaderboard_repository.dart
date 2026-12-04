// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:community_leaderboard/src/domain/api/community_leaderboard_api.dart';
import 'package:community_leaderboard/src/domain/model/leader.dart';
import 'package:community_leaderboard/src/domain/model/leader_mapper.dart';
import 'package:community_leaderboard/src/domain/model/leaders_query.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_api_client/mc_api_client.dart';
import 'package:mc_api_errors/mc_api_errors.dart';
import 'package:mc_paging/mc_paging.dart';
import 'package:mc_prelude/mc_prelude.dart';

/// Pages of leaders as values, never exceptions. Stateless (Tide): what
/// the user selected lives in the flow state, not here.
@injectable
class CommunityLeaderboardRepository {
  const CommunityLeaderboardRepository(this._api);

  final CommunityLeaderboardApi _api;

  Future<Result<Page<Leader>, ApiFailure>> fetchPage(LeadersQuery q) => apiCall(
    () async => (await _api.getLeaders(
      offset: q.offset,
      limit: q.limit,
    )).toDomain(),
  );
}
