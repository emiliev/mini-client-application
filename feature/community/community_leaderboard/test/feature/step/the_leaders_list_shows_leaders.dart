// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';

import '../util/community_leaderboard_env.dart';

/// Usage: the leaders list shows {40} leaders
///
/// The grid's item count: every loaded leader, on screen or not.
Future<void> theLeadersListShowsLeaders(
  WidgetTester tester,
  int count,
) async => expect(leadersShown(tester), count);
