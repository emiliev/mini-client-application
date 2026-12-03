// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';

import '../util/teams_list_env.dart';

/// Usage: the teams list shows {40} teams
///
/// The grid's item count: every loaded team, on screen or not.
Future<void> theTeamsListShowsTeams(
  WidgetTester tester,
  int count,
) async => expect(teamsShown(tester), count);
