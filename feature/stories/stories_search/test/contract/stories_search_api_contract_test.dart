// Contract tests are the one place a feature test reaches `src/` (R7).
import 'package:flutter_test/flutter_test.dart';
import 'package:mc_fixtures_comics/mc_fixtures_comics.dart';
import 'package:mc_mocked_backend/mc_mocked_backend.dart';
import 'package:stories_search/src/domain/api/stories_search_api.dart';
import 'package:stories_search/src/domain/model/story_facets.dart';
import 'package:stories_search/src/domain/model/story_id.dart';
import 'package:stories_search/src/domain/repository/stories_search_repository.dart';

void main() {
  group('StoriesSearchRepository over the fixture backend', () {
    test(
      'a prefix page is the fixture records, in order, with its total',
      () async {
        final backend = MockBackend(domains: [const StoriesMockDomain()]);
        final repository = StoriesSearchRepository(
          StoriesSearchApi(backend.createDio()),
        );

        final result = await repository.fetchPage(
          const StoriesSearchQuery(
            prefix: 'th',
            facets: StoryFacets(),
            offset: 0,
            limit: 20,
          ),
        );

        final page = result.getOrNull()!;
        final expected = [
          for (final r in storyRecords)
            if (r.title.toLowerCase().startsWith('th')) r,
        ];
        expect(expected, isNotEmpty);
        expect(page.total, expected.length);
        expect(page.offset, 0);
        expect(page.limit, 20);
        expect(
          [for (final c in page.results) c.id],
          [for (final r in expected.take(20)) StoryId(r.id)],
        );
        expect(
          [for (final c in page.results) c.title],
          [for (final r in expected.take(20)) r.title],
        );
      },
    );
  });
}
