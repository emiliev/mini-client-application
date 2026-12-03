// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';

import '../util/developer_network_inspector_env.dart';

/// Usage: I don't see the request preview
///
/// The preview page left the flow, and the flow state selects nothing.
Future<void> iDontSeeTheRequestPreview(WidgetTester tester) async {
  expect(
    find.byKey(requestPreviewTitleKey, skipOffstage: false),
    findsNothing,
  );
  expect(requestsFlowState(tester).preview, isNull);
}
