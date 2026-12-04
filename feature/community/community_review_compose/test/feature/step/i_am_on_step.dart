import 'package:flutter_test/flutter_test.dart';

import '../util/community_review_compose_env.dart';

/// Usage: I am on step {1}
///
/// The flow shows that step's page on top (its state's deepest step), and
/// the step bar reads "Step n of N".
Future<void> iAmOnStep(WidgetTester tester, int step) async {
  expect(
    flowState(tester, flowAnchor()).step,
    step - 1,
    reason: 'the flow is on step $step',
  );
  expect(find.text('Step $step of $stepCount'), findsOneWidget);
}
