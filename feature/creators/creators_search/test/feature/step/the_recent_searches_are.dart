// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';

import '../util/creators_search_env.dart';

/// Usage: the recent searches are {'ad'}
///
/// The recent searches show, exactly these, most recent first.
Future<void> theRecentSearchesAre(WidgetTester tester, String queries) async =>
    expect(shownHistory(tester), listArgument(queries));
