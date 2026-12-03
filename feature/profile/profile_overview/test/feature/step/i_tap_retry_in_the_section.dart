// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';

import '../util/profile_overview_env.dart';

/// Usage: I tap Retry in the {'places'} section
///
/// Taps the Retry of that section's own error card.
Future<void> iTapRetryInTheSection(WidgetTester tester, String section) async {
  await letSectionsLand(tester);
  await tapIn(tester, section, find.text(retryLabel(tester)));
}
