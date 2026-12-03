// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';

import '../util/creators_list_env.dart';

/// Usage: I don't see the creator preview
///
/// The preview page left the flow, and the flow state selects nothing.
Future<void> iDontSeeTheCreatorPreview(WidgetTester tester) async {
  expect(
    find.byKey(creatorPreviewTitleKey, skipOffstage: false),
    findsNothing,
  );
  expect(creatorsFlowState(tester).preview, isNull);
}
