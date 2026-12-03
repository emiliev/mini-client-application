// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';

import '../util/library_history_env.dart';

/// Usage: I don't see the visit preview
///
/// The preview page left the flow, and the flow state selects nothing.
Future<void> iDontSeeTheVisitPreview(WidgetTester tester) async {
  expect(
    find.byKey(visitPreviewTitleKey, skipOffstage: false),
    findsNothing,
  );
  expect(visitsFlowState(tester).preview, isNull);
}
