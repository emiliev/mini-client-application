// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_utils/mc_test_utils.dart';

import '../util/creators_list_env.dart';

/// Usage: I scroll the creators list until I see {'Adrian Holloway'}
///
/// Drags the grid until [name] is on screen, then remembers the scroll
/// position for `the creators list keeps its scroll position`.
Future<void> iScrollTheCreatorsListUntilISee(
  WidgetTester tester,
  String name,
) async {
  await tester.scrollUntilVisible(
    find.text(name),
    200,
    scrollable: creatorsScrollable(),
  );
  await mcSettle(tester);
  rememberScrollOffset(creatorsScrollPosition(tester).pixels);
}
