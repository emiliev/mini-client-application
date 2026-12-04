// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';

import '../util/notifications_inbox_env.dart';

/// Usage: the alerts list shows {48} alerts
///
/// The grid's item count: every loaded alert, on screen or not.
Future<void> theAlertsListShowsAlerts(
  WidgetTester tester,
  int count,
) async => expect(alertsShown(tester), count);
