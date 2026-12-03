// Contract tests are the one place a feature test reaches `src/` (R7).
import 'package:flutter_test/flutter_test.dart';
import 'package:mc_fixtures_comics/mc_fixtures_comics.dart';
import 'package:mc_mocked_backend/mc_mocked_backend.dart';
import 'package:series_search/src/domain/api/series_search_api.dart';
import 'package:series_search/src/domain/model/run_facets.dart';
import 'package:series_search/src/domain/model/run_id.dart';
import 'package:series_search/src/domain/repository/series_search_repository.dart';

void main() {
  group('SeriesSearchRepository over the fixture backend', () {
    test(
      'a prefix page is the fixture records, in order, with its total',
      () async {
        final backend = MockBackend(domains: [const RunsMockDomain()]);
        final repository = SeriesSearchRepository(
          SeriesSearchApi(backend.createDio()),
        );

        final result = await repository.fetchPage(
          const RunsSearchQuery(
            prefix: 'la',
            facets: RunFacets(),
            offset: 0,
            limit: 20,
          ),
        );

        final page = result.getOrNull()!;
        final expected = [
          for (final r in runRecords)
            if (r.title.toLowerCase().startsWith('la')) r,
        ];
        expect(expected, isNotEmpty);
        expect(page.total, expected.length);
        expect(page.offset, 0);
        expect(page.limit, 20);
        expect(
          [for (final c in page.results) c.id],
          [for (final r in expected.take(20)) RunId(r.id)],
        );
        expect(
          [for (final c in page.results) c.title],
          [for (final r in expected.take(20)) r.title],
        );
      },
    );
  });
}
