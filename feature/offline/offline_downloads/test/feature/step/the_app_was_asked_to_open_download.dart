// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:offline_downloads/offline_downloads.dart';

import '../util/offline_downloads_env.dart';

/// Usage: the app was asked to open download {'Lanternfall #1'}
///
/// The navigator contract: `openDownload` with [title]'s id, exactly once,
/// and nothing else.
Future<void> theAppWasAskedToOpenDownload(
  WidgetTester tester,
  String title,
) async {
  final navigator = downloadsNavigator();
  final id = DownloadId(downloadTitled(title).id);
  verify(() => navigator.openDownload(id)).called(1);
  verifyNoMoreInteractions(navigator);
}
