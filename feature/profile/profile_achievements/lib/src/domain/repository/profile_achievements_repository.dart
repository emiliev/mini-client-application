// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:injectable/injectable.dart';
import 'package:mc_api_client/mc_api_client.dart';
import 'package:mc_api_errors/mc_api_errors.dart';
import 'package:mc_paging/mc_paging.dart';
import 'package:mc_prelude/mc_prelude.dart';
import 'package:profile_achievements/src/domain/api/profile_achievements_api.dart';
import 'package:profile_achievements/src/domain/model/achievement.dart';
import 'package:profile_achievements/src/domain/model/achievement_mapper.dart';
import 'package:profile_achievements/src/domain/model/achievements_query.dart';

/// Pages of achievements as values, never exceptions. Stateless (Tide): what
/// the user selected lives in the flow state, not here.
@injectable
class ProfileAchievementsRepository {
  const ProfileAchievementsRepository(this._api);

  final ProfileAchievementsApi _api;

  Future<Result<Page<Achievement>, ApiFailure>> fetchPage(
    AchievementsQuery q,
  ) => apiCall(
    () async => (await _api.getAchievements(
      offset: q.offset,
      limit: q.limit,
    )).toDomain(),
  );
}
