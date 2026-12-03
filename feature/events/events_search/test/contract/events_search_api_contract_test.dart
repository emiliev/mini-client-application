// Contract tests are the one place a feature test reaches `src/` (R7).
import 'package:events_search/src/domain/api/events_search_api.dart';
import 'package:events_search/src/domain/model/event_facets.dart';
import 'package:events_search/src/domain/model/event_id.dart';
import 'package:events_search/src/domain/repository/events_search_repository.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mc_fixtures_events/mc_fixtures_events.dart';
import 'package:mc_mocked_backend/mc_mocked_backend.dart';

void main() {
  group('EventsSearchRepository over the fixture backend', () {
    test(
      'a prefix page is the fixture records, in order, with its total',
      () async {
        final backend = MockBackend(domains: [const EventsMockDomain()]);
        final repository = EventsSearchRepository(
          EventsSearchApi(backend.createDio()),
        );

        final result = await repository.fetchPage(
          const EventsSearchQuery(
            prefix: 'as',
            facets: EventFacets(),
            offset: 0,
            limit: 24,
          ),
        );

        final page = result.getOrNull()!;
        final expected = [
          for (final r in eventRecords)
            if (r.name.toLowerCase().startsWith('as')) r,
        ];
        expect(expected, isNotEmpty);
        expect(page.total, expected.length);
        expect(page.offset, 0);
        expect(page.limit, 24);
        expect(
          [for (final c in page.results) c.id],
          [for (final r in expected.take(24)) EventId(r.id)],
        );
        expect(
          [for (final c in page.results) c.name],
          [for (final r in expected.take(24)) r.name],
        );
      },
    );
  });
}
