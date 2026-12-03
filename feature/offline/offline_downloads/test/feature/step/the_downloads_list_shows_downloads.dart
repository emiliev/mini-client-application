// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';

import '../util/offline_downloads_env.dart';

/// Usage: the downloads list shows {48} downloads
///
/// The grid's item count: every loaded download, on screen or not.
Future<void> theDownloadsListShowsDownloads(
  WidgetTester tester,
  int count,
) async => expect(downloadsShown(tester), count);
