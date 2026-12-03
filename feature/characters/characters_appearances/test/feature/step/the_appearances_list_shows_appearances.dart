// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';

import '../util/characters_appearances_env.dart';

/// Usage: the appearances list shows {40} appearances
///
/// The grid's item count: every loaded appearance, on screen or not.
Future<void> theAppearancesListShowsAppearances(
  WidgetTester tester,
  int count,
) async => expect(appearancesShown(tester), count);
