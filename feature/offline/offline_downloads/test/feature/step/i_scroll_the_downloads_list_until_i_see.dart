// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_utils/mc_test_utils.dart';

import '../util/offline_downloads_env.dart';

/// Usage: I scroll the downloads list until I see {'Ravenhollow #4'}
///
/// Drags the grid until [name] is on screen, then remembers the scroll
/// position for `the downloads list keeps its scroll position`.
Future<void> iScrollTheDownloadsListUntilISee(
  WidgetTester tester,
  String name,
) async {
  await tester.scrollUntilVisible(
    find.text(name),
    200,
    scrollable: downloadsScrollable(),
  );
  await mcSettle(tester);
  rememberScrollOffset(downloadsScrollPosition(tester).pixels);
}
