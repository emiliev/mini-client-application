// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:store_catalog/store_catalog.dart';

import '../util/store_catalog_env.dart';

/// Usage: the app was asked to open product {'Anniversary Edition'}
///
/// The navigator contract: `openProduct` with [name]'s id, exactly once,
/// and nothing else.
Future<void> theAppWasAskedToOpenProduct(
  WidgetTester tester,
  String name,
) async {
  final navigator = productsNavigator();
  final id = ProductId(productNamed(name).id);
  verify(() => navigator.openProduct(id)).called(1);
  verifyNoMoreInteractions(navigator);
}
