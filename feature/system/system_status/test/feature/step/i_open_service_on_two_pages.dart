// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_utils/init_flow.dart';
import 'package:mc_test_utils/session.dart';
import 'package:system_status/system_status.dart';

import '../util/system_status_env.dart';

/// Usage: I open service {620019} on two pages
///
/// Two flows of the same service, one above the other (as two tabs or two
/// stacked routes would hold them), each with its own scope and blocs, over
/// one app root: one session, one bus, one backend.
Future<void> iOpenServiceOnTwoPages(WidgetTester tester, int id) async {
  await ensureServicesContainer();
  Widget page(int n) => Expanded(
    child: KeyedSubtree(
      key: servicePageKey(n),
      child: SystemStatusFlow(
        navigator: servicesNavigator(),
        serviceId: ServiceId(id),
      ),
    ),
  );
  await initFlow(
    tester,
    () => servicesTestHost(Column(children: [page(1), page(2)])),
  );
  await mcSettle(tester);
}
