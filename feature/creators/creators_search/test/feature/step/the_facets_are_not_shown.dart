// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';

import '../util/creators_search_env.dart';

/// Usage: the facets are not shown
///
/// No facet chips are on screen (the recent searches show instead).
Future<void> theFacetsAreNotShown(WidgetTester tester) async {
  expect(find.byKey(searchSortKey), findsNothing);
}
