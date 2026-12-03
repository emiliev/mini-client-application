// Contract tests are the one place a feature test reaches `src/` (R7).
import 'package:comics_search/src/domain/api/comics_search_api.dart';
import 'package:comics_search/src/domain/model/issue_facets.dart';
import 'package:comics_search/src/domain/model/issue_id.dart';
import 'package:comics_search/src/domain/repository/comics_search_repository.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mc_fixtures_comics/mc_fixtures_comics.dart';
import 'package:mc_mocked_backend/mc_mocked_backend.dart';

void main() {
  group('ComicsSearchRepository over the fixture backend', () {
    test(
      'a prefix page is the fixture records, in order, with its total',
      () async {
        final backend = MockBackend(domains: [const IssuesMockDomain()]);
        final repository = ComicsSearchRepository(
          ComicsSearchApi(backend.createDio()),
        );

        final result = await repository.fetchPage(
          const IssuesSearchQuery(
            prefix: 'as',
            facets: IssueFacets(),
            offset: 0,
            limit: 24,
          ),
        );

        final page = result.getOrNull()!;
        final expected = [
          for (final r in issueRecords)
            if (r.title.toLowerCase().startsWith('as')) r,
        ];
        expect(expected, isNotEmpty);
        expect(page.total, expected.length);
        expect(page.offset, 0);
        expect(page.limit, 24);
        expect(
          [for (final c in page.results) c.id],
          [for (final r in expected.take(24)) IssueId(r.id)],
        );
        expect(
          [for (final c in page.results) c.title],
          [for (final r in expected.take(24)) r.title],
        );
      },
    );
  });
}
