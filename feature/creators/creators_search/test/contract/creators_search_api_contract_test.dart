// Contract tests are the one place a feature test reaches `src/` (R7).
import 'package:creators_search/src/domain/api/creators_search_api.dart';
import 'package:creators_search/src/domain/model/creator_facets.dart';
import 'package:creators_search/src/domain/model/creator_id.dart';
import 'package:creators_search/src/domain/repository/creators_search_repository.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mc_fixtures_comics/mc_fixtures_comics.dart';
import 'package:mc_mocked_backend/mc_mocked_backend.dart';

void main() {
  group('CreatorsSearchRepository over the fixture backend', () {
    test(
      'a prefix page is the fixture records, in order, with its total',
      () async {
        final backend = MockBackend(domains: [const CreatorsMockDomain()]);
        final repository = CreatorsSearchRepository(
          CreatorsSearchApi(backend.createDio()),
        );

        final result = await repository.fetchPage(
          const CreatorsSearchQuery(
            prefix: 'ad',
            facets: CreatorFacets(),
            offset: 0,
            limit: 20,
          ),
        );

        final page = result.getOrNull()!;
        final expected = [
          for (final r in creatorRecords)
            if (r.name.toLowerCase().startsWith('ad')) r,
        ];
        expect(expected, isNotEmpty);
        expect(page.total, expected.length);
        expect(page.offset, 0);
        expect(page.limit, 20);
        expect(
          [for (final c in page.results) c.id],
          [for (final r in expected.take(20)) CreatorId(r.id)],
        );
        expect(
          [for (final c in page.results) c.name],
          [for (final r in expected.take(20)) r.name],
        );
      },
    );
  });
}
