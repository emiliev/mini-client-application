// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';

import '../util/comics_release_calendar_env.dart';

/// Usage: the releases list shows {48} releases
///
/// The grid's item count: every loaded release, on screen or not.
Future<void> theReleasesListShowsReleases(
  WidgetTester tester,
  int count,
) async => expect(releasesShown(tester), count);
