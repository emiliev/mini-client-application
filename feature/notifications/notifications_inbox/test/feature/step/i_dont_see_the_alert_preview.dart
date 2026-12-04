// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';

import '../util/notifications_inbox_env.dart';

/// Usage: I don't see the alert preview
///
/// The preview page left the flow, and the flow state selects nothing.
Future<void> iDontSeeTheAlertPreview(WidgetTester tester) async {
  expect(
    find.byKey(alertPreviewTitleKey, skipOffstage: false),
    findsNothing,
  );
  expect(alertsFlowState(tester).preview, isNull);
}
