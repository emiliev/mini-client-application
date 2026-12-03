// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:teams_list/teams_list.dart';

import '../util/teams_list_env.dart';

/// Usage: the app was asked to open team {'Amber Guild'}
///
/// The navigator contract: `openTeam` with [name]'s id, exactly once,
/// and nothing else.
Future<void> theAppWasAskedToOpenTeam(
  WidgetTester tester,
  String name,
) async {
  final navigator = teamsNavigator();
  final id = TeamId(teamNamed(name).id);
  verify(() => navigator.openTeam(id)).called(1);
  verifyNoMoreInteractions(navigator);
}
