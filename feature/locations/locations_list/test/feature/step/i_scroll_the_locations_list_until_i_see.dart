// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_utils/mc_test_utils.dart';

import '../util/locations_list_env.dart';

/// Usage: I scroll the locations list until I see {'Hollow Crossing'}
///
/// Drags the grid until [name] is on screen, then remembers the scroll
/// position for `the locations list keeps its scroll position`.
Future<void> iScrollTheLocationsListUntilISee(
  WidgetTester tester,
  String name,
) async {
  await tester.scrollUntilVisible(
    find.text(name),
    200,
    scrollable: locationsScrollable(),
  );
  await mcSettle(tester);
  rememberScrollOffset(locationsScrollPosition(tester).pixels);
}
