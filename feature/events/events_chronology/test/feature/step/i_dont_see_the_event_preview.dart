// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';

import '../util/events_chronology_env.dart';

/// Usage: I don't see the event preview
///
/// The preview page left the flow, and the flow state selects nothing.
Future<void> iDontSeeTheEventPreview(WidgetTester tester) async {
  expect(
    find.byKey(eventPreviewTitleKey, skipOffstage: false),
    findsNothing,
  );
  expect(eventsFlowState(tester).preview, isNull);
}
