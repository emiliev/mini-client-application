import 'package:flutter_test/flutter_test.dart';
import 'package:help_contact/help_contact.dart';

import '../util/help_contact_env.dart';

/// Usage: the flow completed with {'tk-1'}
///
/// The flow ended once, with that id as its result (`onComplete`): what
/// the wiring hands back to the caller.
Future<void> theFlowCompletedWith(WidgetTester tester, String id) async =>
    expect(flowResults(), [TicketId(id)], reason: 'the flow result');
