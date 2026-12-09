// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:characters_powers/characters_powers.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_utils/init_flow.dart';
import 'package:mc_test_utils/session.dart';

import '../util/characters_powers_env.dart';

/// Usage: I open power {360008} on two pages
///
/// Two flows of the same power, one above the other (as two tabs or two
/// stacked routes would hold them), each with its own scope and blocs, over
/// one app root: one session, one bus, one backend.
Future<void> iOpenPowerOnTwoPages(WidgetTester tester, int id) async {
  await ensurePowersContainer();
  Widget page(int n) => Expanded(
    child: KeyedSubtree(
      key: powerPageKey(n),
      child: CharactersPowersFlow(
        navigator: powersNavigator(),
        powerId: PowerId(id),
      ),
    ),
  );
  await initFlow(
    tester,
    () => powersTestHost(Column(children: [page(1), page(2)])),
  );
  await mcSettle(tester);
}
