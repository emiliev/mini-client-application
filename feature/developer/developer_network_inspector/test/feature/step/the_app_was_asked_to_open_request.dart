// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:developer_network_inspector/developer_network_inspector.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../util/developer_network_inspector_env.dart';

/// Usage: the app was asked to open request {'DELETE /v1/characters'}
///
/// The navigator contract: `openRequest` with [name]'s id, exactly once,
/// and nothing else.
Future<void> theAppWasAskedToOpenRequest(
  WidgetTester tester,
  String name,
) async {
  final navigator = requestsNavigator();
  final id = RequestId(requestNamed(name).id);
  verify(() => navigator.openRequest(id)).called(1);
  verifyNoMoreInteractions(navigator);
}
