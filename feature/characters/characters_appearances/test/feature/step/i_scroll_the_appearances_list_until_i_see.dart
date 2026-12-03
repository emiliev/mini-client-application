// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_utils/mc_test_utils.dart';

import '../util/characters_appearances_env.dart';

/// Usage: I scroll the appearances list until I see {'Duskline #5'}
///
/// Drags the grid until [name] is on screen, then remembers the scroll
/// position for `the appearances list keeps its scroll position`.
Future<void> iScrollTheAppearancesListUntilISee(
  WidgetTester tester,
  String name,
) async {
  await tester.scrollUntilVisible(
    find.text(name),
    200,
    scrollable: appearancesScrollable(),
  );
  await mcSettle(tester);
  rememberScrollOffset(appearancesScrollPosition(tester).pixels);
}
