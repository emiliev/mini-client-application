// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_utils/mc_test_utils.dart';

import '../util/library_collections_env.dart';

/// Usage: I scroll the volumes list until I see {'Driftwood Vol. 8'}
///
/// Drags the grid until [name] is on screen, then remembers the scroll
/// position for `the volumes list keeps its scroll position`.
Future<void> iScrollTheVolumesListUntilISee(
  WidgetTester tester,
  String name,
) async {
  await tester.scrollUntilVisible(
    find.text(name),
    200,
    scrollable: volumesScrollable(),
  );
  await mcSettle(tester);
  rememberScrollOffset(volumesScrollPosition(tester).pixels);
}
