// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_utils/init_flow.dart';
import 'package:mc_test_utils/session.dart';
import 'package:series_details/series_details.dart';

import '../util/series_details_env.dart';

/// Usage: I open run {420037} on two pages
///
/// Two flows of the same run, one above the other (as two tabs or two
/// stacked routes would hold them), each with its own scope and blocs, over
/// one app root: one session, one bus, one backend.
Future<void> iOpenRunOnTwoPages(WidgetTester tester, int id) async {
  await ensureRunsContainer();
  Widget page(int n) => Expanded(
    child: KeyedSubtree(
      key: runPageKey(n),
      child: SeriesDetailsFlow(
        navigator: runsNavigator(),
        runId: RunId(id),
      ),
    ),
  );
  await initFlow(
    tester,
    () => runsTestHost(Column(children: [page(1), page(2)])),
  );
  await mcSettle(tester);
}
