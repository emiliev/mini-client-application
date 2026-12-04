import 'package:community_review_compose/community_review_compose.dart';
import 'package:flutter_test/flutter_test.dart';

import '../util/community_review_compose_env.dart';

/// Usage: the flow completed with {'rv-1'}
///
/// The flow ended once, with that id as its result (`onComplete`): what
/// the wiring hands back to the caller.
Future<void> theFlowCompletedWith(WidgetTester tester, String id) async =>
    expect(flowResults(), [ReviewId(id)], reason: 'the flow result');
