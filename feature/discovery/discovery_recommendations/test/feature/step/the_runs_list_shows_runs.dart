// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';

import '../util/discovery_recommendations_env.dart';

/// Usage: the runs list shows {48} runs
///
/// The grid's item count: every loaded run, on screen or not.
Future<void> theRunsListShowsRuns(
  WidgetTester tester,
  int count,
) async => expect(runsShown(tester), count);
