// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:events_participants/events_participants.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_utils/init_flow.dart';
import 'package:mc_test_utils/session.dart';

import '../util/events_participants_env.dart';

/// Usage: I open event {340039} on two pages
///
/// Two flows of the same event, one above the other (as two tabs or two
/// stacked routes would hold them), each with its own scope and blocs, over
/// one app root: one session, one bus, one backend.
Future<void> iOpenEventOnTwoPages(WidgetTester tester, int id) async {
  await ensureEventsContainer();
  Widget page(int n) => Expanded(
    child: KeyedSubtree(
      key: eventPageKey(n),
      child: EventsParticipantsFlow(
        navigator: eventsNavigator(),
        eventId: EventId(id),
      ),
    ),
  );
  await initFlow(
    tester,
    () => eventsTestHost(Column(children: [page(1), page(2)])),
  );
  await mcSettle(tester);
}
