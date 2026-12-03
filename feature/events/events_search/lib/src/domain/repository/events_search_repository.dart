import 'package:events_search/src/domain/api/events_search_api.dart';
import 'package:events_search/src/domain/model/event.dart';
import 'package:events_search/src/domain/model/event_facets.dart';
import 'package:events_search/src/domain/model/event_mapper.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_api_client/mc_api_client.dart';
import 'package:mc_api_errors/mc_api_errors.dart';
import 'package:mc_paging/mc_paging.dart';
import 'package:mc_prelude/mc_prelude.dart';

/// Pages of matching events as values, never exceptions. Stateless
/// (Tide): which query and facets are on screen live in the bloc.
@injectable
class EventsSearchRepository {
  const EventsSearchRepository(this._api);

  final EventsSearchApi _api;

  Future<Result<Page<Event>, ApiFailure>> fetchPage(
    EventsSearchQuery query,
  ) => apiCall(
    () async => (await _api.getPage(
      prefix: query.prefix,
      orderBy: query.facets.sort.wireName,
      offset: query.offset,
      limit: query.limit,
    )).toDomain(),
  );
}
