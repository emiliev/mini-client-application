// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';

import '../util/library_reading_lists_env.dart';

/// Usage: the shelves list shows {48} shelves
///
/// The grid's item count: every loaded shelf, on screen or not.
Future<void> theShelvesListShowsShelves(
  WidgetTester tester,
  int count,
) async => expect(shelvesShown(tester), count);
