// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';
import 'package:locations_list/locations_list.dart';
import 'package:mocktail/mocktail.dart';

import '../util/locations_list_env.dart';

/// Usage: the app was asked to open location {'Ashen Bay'}
///
/// The navigator contract: `openLocation` with [name]'s id, exactly once,
/// and nothing else.
Future<void> theAppWasAskedToOpenLocation(
  WidgetTester tester,
  String name,
) async {
  final navigator = locationsNavigator();
  final id = LocationId(locationNamed(name).id);
  verify(() => navigator.openLocation(id)).called(1);
  verifyNoMoreInteractions(navigator);
}
