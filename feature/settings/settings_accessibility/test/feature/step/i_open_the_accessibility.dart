// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_utils/init_flow.dart';
import 'package:mc_test_utils/session.dart';

import '../util/settings_accessibility_env.dart';

/// Usage: I open the accessibility
///
/// The flow as the app builds it, over the test root, then the screen
/// settles.
Future<void> iOpenTheAccessibility(WidgetTester tester) async {
  await ensureSettingsContainer();
  await initFlow(tester, settingsFlowUnderTest);
  await mcSettle(tester);
  expect(find.byKey(choicesBodyKey), findsOneWidget);
}
