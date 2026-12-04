// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';

import '../util/discovery_recommendations_env.dart';

/// Usage: the runs list keeps its scroll position
///
/// The grid is where `I scroll the runs list until I see` left it, and
/// that was not the top.
Future<void> theRunsListKeepsItsScrollPosition(
  WidgetTester tester,
) async {
  final remembered = rememberedScrollOffset();
  expect(remembered, isNotNull, reason: 'no earlier step scrolled the list');
  expect(remembered, greaterThan(0), reason: 'the list was scrolled down');
  expect(runsScrollPosition(tester).pixels, remembered);
}
