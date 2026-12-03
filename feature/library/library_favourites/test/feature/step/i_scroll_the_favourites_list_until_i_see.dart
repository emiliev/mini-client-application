// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_utils/mc_test_utils.dart';

import '../util/library_favourites_env.dart';

/// Usage: I scroll the favourites list until I see {'Dusk Signal'}
///
/// Drags the grid until [name] is on screen, then remembers the scroll
/// position for `the favourites list keeps its scroll position`.
Future<void> iScrollTheFavouritesListUntilISee(
  WidgetTester tester,
  String name,
) async {
  await tester.scrollUntilVisible(
    find.text(name),
    200,
    scrollable: favouritesScrollable(),
  );
  await mcSettle(tester);
  rememberScrollOffset(favouritesScrollPosition(tester).pixels);
}
