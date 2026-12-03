// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';
import 'package:library_collections/library_collections.dart';
import 'package:mocktail/mocktail.dart';

import '../util/library_collections_env.dart';

/// Usage: the app was asked to open volume {'Ashgrove Vol. 1'}
///
/// The navigator contract: `openVolume` with [title]'s id, exactly once,
/// and nothing else.
Future<void> theAppWasAskedToOpenVolume(
  WidgetTester tester,
  String title,
) async {
  final navigator = volumesNavigator();
  final id = VolumeId(volumeTitled(title).id);
  verify(() => navigator.openVolume(id)).called(1);
  verifyNoMoreInteractions(navigator);
}
