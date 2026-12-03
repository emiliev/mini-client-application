// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';

import '../util/profile_overview_env.dart';

/// Usage: the sections are {'Favourite teams, Places visited, Creators I follow'}
///
/// The section headers from the top of the my_profile to its end are exactly
/// these, in this order.
Future<void> theSectionsAre(WidgetTester tester, String titles) async {
  await letSectionsLand(tester);
  expect(
    await sectionTitlesInOrder(tester),
    [for (final t in titles.split(',')) t.trim()],
    reason: 'the sections, top to bottom',
  );
}
