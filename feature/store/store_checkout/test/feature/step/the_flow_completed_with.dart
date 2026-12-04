import 'package:flutter_test/flutter_test.dart';
import 'package:store_checkout/store_checkout.dart';

import '../util/store_checkout_env.dart';

/// Usage: the flow completed with {'od-1'}
///
/// The flow ended once, with that id as its result (`onComplete`): what
/// the wiring hands back to the caller.
Future<void> theFlowCompletedWith(WidgetTester tester, String id) async =>
    expect(flowResults(), [PurchaseId(id)], reason: 'the flow result');
