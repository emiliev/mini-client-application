// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';

import '../util/creators_bibliography_env.dart';

/// Usage: the issues list shows {40} issues
///
/// The grid's item count: every loaded issue, on screen or not.
Future<void> theIssuesListShowsIssues(
  WidgetTester tester,
  int count,
) async => expect(issuesShown(tester), count);
