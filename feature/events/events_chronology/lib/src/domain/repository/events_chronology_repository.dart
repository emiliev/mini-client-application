// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:events_chronology/src/domain/api/events_chronology_api.dart';
import 'package:events_chronology/src/domain/model/event.dart';
import 'package:events_chronology/src/domain/model/event_mapper.dart';
import 'package:events_chronology/src/domain/model/events_query.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_api_client/mc_api_client.dart';
import 'package:mc_api_errors/mc_api_errors.dart';
import 'package:mc_paging/mc_paging.dart';
import 'package:mc_prelude/mc_prelude.dart';

/// Pages of events as values, never exceptions. Stateless (Tide): what
/// the user selected lives in the flow state, not here.
@injectable
class EventsChronologyRepository {
  const EventsChronologyRepository(this._api);

  final EventsChronologyApi _api;

  Future<Result<Page<Event>, ApiFailure>> fetchPage(EventsQuery q) => apiCall(
    () async => (await _api.getEvents(
      offset: q.offset,
      limit: q.limit,
    )).toDomain(),
  );
}
