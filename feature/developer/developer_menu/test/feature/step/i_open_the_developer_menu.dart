// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_utils/init_flow.dart';
import 'package:mc_test_utils/session.dart';

import '../util/developer_menu_env.dart';

/// Usage: I open the developer menu
///
/// The flow as the app builds it, over the test root, then the screen
/// settles.
Future<void> iOpenTheDeveloperMenu(WidgetTester tester) async {
  await ensureSettingsContainer();
  await initFlow(tester, settingsFlowUnderTest);
  await mcSettle(tester);
  expect(find.byKey(indexBodyKey), findsOneWidget);
}
