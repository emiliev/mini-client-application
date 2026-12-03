// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_utils/mc_test_utils.dart';

import '../util/stories_list_env.dart';

/// Usage: I scroll the stories list until the next page loads
///
/// Real drags, 200 px at a time, until the grid holds more stories than
/// before (the load-more threshold fired and the page arrived).
Future<void> iScrollTheStoriesListUntilTheNextPageLoads(
  WidgetTester tester,
) async {
  final before = storiesShown(tester);
  for (var drags = 0; drags < 100; drags++) {
    await tester.drag(storiesScrollable(), const Offset(0, -200));
    await tester.pump(const Duration(milliseconds: 100));
    if (storiesShown(tester) > before) {
      await mcSettle(tester);
      return;
    }
  }
  fail('the grid still holds $before stories after 100 drags');
}
