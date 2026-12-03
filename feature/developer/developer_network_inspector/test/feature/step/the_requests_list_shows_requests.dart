// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';

import '../util/developer_network_inspector_env.dart';

/// Usage: the requests list shows {48} requests
///
/// The grid's item count: every loaded request, on screen or not.
Future<void> theRequestsListShowsRequests(
  WidgetTester tester,
  int count,
) async => expect(requestsShown(tester), count);
