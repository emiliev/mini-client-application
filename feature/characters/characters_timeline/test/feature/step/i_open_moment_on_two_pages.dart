// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:characters_timeline/characters_timeline.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_utils/init_flow.dart';
import 'package:mc_test_utils/session.dart';

import '../util/characters_timeline_env.dart';

/// Usage: I open moment {370000} on two pages
///
/// Two flows of the same moment, one above the other (as two tabs or two
/// stacked routes would hold them), each with its own scope and blocs, over
/// one app root: one session, one bus, one backend.
Future<void> iOpenMomentOnTwoPages(WidgetTester tester, int id) async {
  await ensureMomentsContainer();
  Widget page(int n) => Expanded(
    child: KeyedSubtree(
      key: momentPageKey(n),
      child: CharactersTimelineFlow(
        navigator: momentsNavigator(),
        momentId: MomentId(id),
      ),
    ),
  );
  await initFlow(
    tester,
    () => momentsTestHost(Column(children: [page(1), page(2)])),
  );
  await mcSettle(tester);
}
