// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_steps/interaction/i_type.dart';

import '../util/creators_search_env.dart';

/// Usage: I search for each of {'ad'}
///
/// Types each query in turn (`I type`), letting each search be answered
/// before the next.
Future<void> iSearchForEachOf(WidgetTester tester, String queries) async {
  for (final query in listArgument(queries)) {
    await iType(tester, query);
  }
}
