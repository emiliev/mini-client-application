// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:comics_release_calendar/src/domain/api/comics_release_calendar_api.dart';
import 'package:comics_release_calendar/src/domain/model/release.dart';
import 'package:comics_release_calendar/src/domain/model/release_mapper.dart';
import 'package:comics_release_calendar/src/domain/model/releases_query.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_api_client/mc_api_client.dart';
import 'package:mc_api_errors/mc_api_errors.dart';
import 'package:mc_paging/mc_paging.dart';
import 'package:mc_prelude/mc_prelude.dart';

/// Pages of releases as values, never exceptions. Stateless (Tide): what
/// the user selected lives in the flow state, not here.
@injectable
class ComicsReleaseCalendarRepository {
  const ComicsReleaseCalendarRepository(this._api);

  final ComicsReleaseCalendarApi _api;

  Future<Result<Page<Release>, ApiFailure>> fetchPage(ReleasesQuery q) =>
      apiCall(
        () async => (await _api.getReleases(
          offset: q.offset,
          limit: q.limit,
        )).toDomain(),
      );
}
