// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_utils/init_flow.dart';
import 'package:mc_test_utils/session.dart';
import 'package:notifications_details/notifications_details.dart';

import '../util/notifications_details_env.dart';

/// Usage: I open alert {590023} on two pages
///
/// Two flows of the same alert, one above the other (as two tabs or two
/// stacked routes would hold them), each with its own scope and blocs, over
/// one app root: one session, one bus, one backend.
Future<void> iOpenAlertOnTwoPages(WidgetTester tester, int id) async {
  await ensureAlertsContainer();
  Widget page(int n) => Expanded(
    child: KeyedSubtree(
      key: alertPageKey(n),
      child: NotificationsDetailsFlow(
        navigator: alertsNavigator(),
        alertId: AlertId(id),
      ),
    ),
  );
  await initFlow(
    tester,
    () => alertsTestHost(Column(children: [page(1), page(2)])),
  );
  await mcSettle(tester);
}
