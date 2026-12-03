import 'package:comics_filter_picker/comics_filter_picker.dart';
import 'package:flutter_test/flutter_test.dart';

import '../util/comics_filter_picker_env.dart';

/// Usage: the flow completed with {'cf-1'}
///
/// The flow ended once, with that id as its result (`onComplete`): what
/// the wiring hands back to the caller.
Future<void> theFlowCompletedWith(WidgetTester tester, String id) async =>
    expect(flowResults(), [FilterId(id)], reason: 'the flow result');
