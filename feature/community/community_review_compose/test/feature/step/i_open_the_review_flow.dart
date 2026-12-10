import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_utils/init_flow.dart';
import 'package:mc_test_utils/session.dart';

import '../util/community_review_compose_env.dart';

/// Usage: I open the review flow
///
/// Enters the feature the way the app does: through its flow (barrel only),
/// with the navigator passed in the constructor and a result recorder as
/// `onComplete` [tide-nav §3.1].
Future<void> iOpenTheReviewFlow(WidgetTester tester) async {
  await ensureContainer();
  await initFlow(tester, flowUnderTest);
  await mcSettle(tester);
}
