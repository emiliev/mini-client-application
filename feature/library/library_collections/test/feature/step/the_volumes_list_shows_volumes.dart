// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';

import '../util/library_collections_env.dart';

/// Usage: the volumes list shows {40} volumes
///
/// The grid's item count: every loaded volume, on screen or not.
Future<void> theVolumesListShowsVolumes(
  WidgetTester tester,
  int count,
) async => expect(volumesShown(tester), count);
