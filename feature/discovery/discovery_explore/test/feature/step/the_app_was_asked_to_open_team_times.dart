import 'package:flutter_test/flutter_test.dart';

import '../util/discovery_explore_env.dart';

/// Usage: the app was asked to open team {300000} {1} times
///
/// `openTeam` was called exactly [count] times in all with that
/// team, and with no other team.
Future<void> theAppWasAskedToOpenTeamTimes(
  WidgetTester tester,
  int id,
  int count,
) async {
  final calls = navigatorCalls().where((c) => c.startsWith('team '));
  expect(calls, List.filled(count, 'team $id'), reason: 'teams opened');
}
