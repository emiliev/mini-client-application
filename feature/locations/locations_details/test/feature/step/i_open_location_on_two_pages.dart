// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:locations_details/locations_details.dart';
import 'package:mc_test_utils/init_flow.dart';
import 'package:mc_test_utils/session.dart';

import '../util/locations_details_env.dart';

/// Usage: I open location {310026} on two pages
///
/// Two flows of the same location, one above the other (as two tabs or two
/// stacked routes would hold them), each with its own scope and blocs, over
/// one app root: one session, one bus, one backend.
Future<void> iOpenLocationOnTwoPages(WidgetTester tester, int id) async {
  await ensureLocationsContainer();
  Widget page(int n) => Expanded(
    child: KeyedSubtree(
      key: locationPageKey(n),
      child: LocationsDetailsFlow(
        navigator: locationsNavigator(),
        locationId: LocationId(id),
      ),
    ),
  );
  await initFlow(
    tester,
    () => locationsTestHost(Column(children: [page(1), page(2)])),
  );
  await mcSettle(tester);
}
