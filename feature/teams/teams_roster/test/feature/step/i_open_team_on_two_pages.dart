// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_utils/init_flow.dart';
import 'package:mc_test_utils/session.dart';
import 'package:teams_roster/teams_roster.dart';

import '../util/teams_roster_env.dart';

/// Usage: I open team {300051} on two pages
///
/// Two flows of the same team, one above the other (as two tabs or two
/// stacked routes would hold them), each with its own scope and blocs, over
/// one app root: one session, one bus, one backend.
Future<void> iOpenTeamOnTwoPages(WidgetTester tester, int id) async {
  await ensureTeamsContainer();
  Widget page(int n) => Expanded(
    child: KeyedSubtree(
      key: teamPageKey(n),
      child: TeamsRosterFlow(
        navigator: teamsNavigator(),
        teamId: TeamId(id),
      ),
    ),
  );
  await initFlow(
    tester,
    () => teamsTestHost(Column(children: [page(1), page(2)])),
  );
  await mcSettle(tester);
}
