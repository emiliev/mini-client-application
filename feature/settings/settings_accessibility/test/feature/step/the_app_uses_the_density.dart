import 'package:flutter_test/flutter_test.dart';

import '../util/settings_accessibility_env.dart';

/// Usage: the app uses the density {'compact'}
///
/// The app-wide appearance holds [wire] as its density (the value the
/// identity contract spells it).
Future<void> theAppUsesTheDensity(WidgetTester tester, String wire) async {
  expect(appearance().snapshot.preferences.density.wire, wire);
}
