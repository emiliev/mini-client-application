// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';

import '../util/library_history_env.dart';

/// Usage: the visits list shows {48} visits
///
/// The grid's item count: every loaded visit, on screen or not.
Future<void> theVisitsListShowsVisits(
  WidgetTester tester,
  int count,
) async => expect(visitsShown(tester), count);
