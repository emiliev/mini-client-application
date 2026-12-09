// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_utils/init_flow.dart';
import 'package:mc_test_utils/session.dart';

import '../util/library_collection_stats_env.dart';

/// Usage: I open the collection stats
///
/// Enters the feature the way the app does: through its flow (barrel only),
/// with the navigator passed in the constructor.
Future<void> iOpenTheCollectionStats(WidgetTester tester) async {
  await ensureLibraryCollectionStatsContainer();
  await initFlow(
    tester,
    () => libraryCollectionStatsTestHost(libraryCollectionStatsFlowUnderTest()),
  );
  await mcSettle(tester);
}
