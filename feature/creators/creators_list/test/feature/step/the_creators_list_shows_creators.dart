// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';

import '../util/creators_list_env.dart';

/// Usage: the creators list shows {40} creators
///
/// The grid's item count: every loaded creator, on screen or not.
Future<void> theCreatorsListShowsCreators(
  WidgetTester tester,
  int count,
) async => expect(creatorsShown(tester), count);
