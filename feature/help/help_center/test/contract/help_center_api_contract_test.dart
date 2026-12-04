// Contract tests are the one place a feature test reaches `src/` (R7).
import 'package:flutter_test/flutter_test.dart';
import 'package:help_center/src/domain/api/help_center_api.dart';
import 'package:help_center/src/domain/model/topic_facets.dart';
import 'package:help_center/src/domain/model/topic_id.dart';
import 'package:help_center/src/domain/repository/help_center_repository.dart';
import 'package:mc_fixtures_editorial/mc_fixtures_editorial.dart';
import 'package:mc_mocked_backend/mc_mocked_backend.dart';

void main() {
  group('HelpCenterRepository over the fixture backend', () {
    test(
      'a prefix page is the fixture records, in order, with its total',
      () async {
        final backend = MockBackend(domains: [const TopicsMockDomain()]);
        final repository = HelpCenterRepository(
          HelpCenterApi(backend.createDio()),
        );

        final result = await repository.fetchPage(
          const TopicsSearchQuery(
            prefix: 're',
            facets: TopicFacets(),
            offset: 0,
            limit: 20,
          ),
        );

        final page = result.getOrNull()!;
        final expected = [
          for (final r in topicRecords)
            if (r.title.toLowerCase().startsWith('re')) r,
        ];
        expect(expected, isNotEmpty);
        expect(page.total, expected.length);
        expect(page.offset, 0);
        expect(page.limit, 20);
        expect(
          [for (final c in page.results) c.id],
          [for (final r in expected.take(20)) TopicId(r.id)],
        );
        expect(
          [for (final c in page.results) c.title],
          [for (final r in expected.take(20)) r.title],
        );
      },
    );
  });
}
