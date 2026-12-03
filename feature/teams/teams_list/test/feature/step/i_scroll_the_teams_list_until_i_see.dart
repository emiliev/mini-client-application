// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_utils/mc_test_utils.dart';

import '../util/teams_list_env.dart';

/// Usage: I scroll the teams list until I see {'Copper Wardens'}
///
/// Drags the grid until [name] is on screen, then remembers the scroll
/// position for `the teams list keeps its scroll position`.
Future<void> iScrollTheTeamsListUntilISee(
  WidgetTester tester,
  String name,
) async {
  await tester.scrollUntilVisible(
    find.text(name),
    200,
    scrollable: teamsScrollable(),
  );
  await mcSettle(tester);
  rememberScrollOffset(teamsScrollPosition(tester).pixels);
}
