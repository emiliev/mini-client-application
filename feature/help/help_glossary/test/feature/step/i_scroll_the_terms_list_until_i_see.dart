// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_utils/mc_test_utils.dart';

import '../util/help_glossary_env.dart';

/// Usage: I scroll the terms list until I see {'Legacy edition'}
///
/// Drags the grid until [name] is on screen, then remembers the scroll
/// position for `the terms list keeps its scroll position`.
Future<void> iScrollTheTermsListUntilISee(
  WidgetTester tester,
  String name,
) async {
  await tester.scrollUntilVisible(
    find.text(name),
    200,
    scrollable: termsScrollable(),
  );
  await mcSettle(tester);
  rememberScrollOffset(termsScrollPosition(tester).pixels);
}
