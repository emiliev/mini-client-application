// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:creators_details/creators_details.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_utils/init_flow.dart';
import 'package:mc_test_utils/session.dart';

import '../util/creators_details_env.dart';

/// Usage: I open creator {320059} on two pages
///
/// Two flows of the same creator, one above the other (as two tabs or two
/// stacked routes would hold them), each with its own scope and blocs, over
/// one app root: one session, one bus, one backend.
Future<void> iOpenCreatorOnTwoPages(WidgetTester tester, int id) async {
  await ensureCreatorsContainer();
  Widget page(int n) => Expanded(
    child: KeyedSubtree(
      key: creatorPageKey(n),
      child: CreatorsDetailsFlow(
        navigator: creatorsNavigator(),
        creatorId: CreatorId(id),
      ),
    ),
  );
  await initFlow(
    tester,
    () => creatorsTestHost(Column(children: [page(1), page(2)])),
  );
  await mcSettle(tester);
}
