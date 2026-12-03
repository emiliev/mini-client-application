// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';

import '../util/library_collection_stats_env.dart';

/// Usage: the {'owned'} section is ready
///
/// The section shows its content, and neither its skeleton nor its error.
Future<void> theSectionIsReady(WidgetTester tester, String section) async {
  await letSectionsLand(tester);
  final content = find.byKey(sectionPartKey(section, 'content'));
  await scrollLibraryCollectionStatsUntilVisible(tester, content);
  expect(content, findsOneWidget, reason: 'the $section content');
  for (final part in ['error', 'skeleton', 'empty']) {
    expect(
      find.byKey(sectionPartKey(section, part)),
      findsNothing,
      reason: 'the $section section is not $part',
    );
  }
}
