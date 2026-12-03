import 'package:flutter_test/flutter_test.dart';

import '../util/comics_filter_picker_env.dart';

/// Usage: the flow has not completed
///
/// `onComplete` was not called: the flow has no result.
Future<void> theFlowHasNotCompleted(WidgetTester tester) async =>
    expect(flowResults(), isEmpty, reason: 'no result yet');
