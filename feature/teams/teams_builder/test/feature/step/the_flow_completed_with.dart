import 'package:flutter_test/flutter_test.dart';
import 'package:teams_builder/teams_builder.dart';

import '../util/teams_builder_env.dart';

/// Usage: the flow completed with {'tm-1'}
///
/// The flow ended once, with that id as its result (`onComplete`): what
/// the wiring hands back to the caller.
Future<void> theFlowCompletedWith(WidgetTester tester, String id) async =>
    expect(flowResults(), [TeamId(id)], reason: 'the flow result');
