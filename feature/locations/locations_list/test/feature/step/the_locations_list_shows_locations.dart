// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';

import '../util/locations_list_env.dart';

/// Usage: the locations list shows {48} locations
///
/// The grid's item count: every loaded location, on screen or not.
Future<void> theLocationsListShowsLocations(
  WidgetTester tester,
  int count,
) async => expect(locationsShown(tester), count);
