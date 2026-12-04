// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';

import '../util/help_glossary_env.dart';

/// Usage: I don't see the term preview
///
/// The preview page left the flow, and the flow state selects nothing.
Future<void> iDontSeeTheTermPreview(WidgetTester tester) async {
  expect(
    find.byKey(termPreviewTitleKey, skipOffstage: false),
    findsNothing,
  );
  expect(termsFlowState(tester).preview, isNull);
}
