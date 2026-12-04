// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:community_leaderboard/community_leaderboard.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../util/community_leaderboard_env.dart';

/// Usage: the app was asked to open leader {'Amber Lou'}
///
/// The navigator contract: `openLeader` with [handle]'s id, exactly once,
/// and nothing else.
Future<void> theAppWasAskedToOpenLeader(
  WidgetTester tester,
  String handle,
) async {
  final navigator = leadersNavigator();
  final id = LeaderId(leaderHandled(handle).id);
  verify(() => navigator.openLeader(id)).called(1);
  verifyNoMoreInteractions(navigator);
}
