// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';

import '../util/stories_arcs_env.dart';

/// Usage: the arcs list shows {40} arcs
///
/// The grid's item count: every loaded arc, on screen or not.
Future<void> theArcsListShowsArcs(
  WidgetTester tester,
  int count,
) async => expect(arcsShown(tester), count);
