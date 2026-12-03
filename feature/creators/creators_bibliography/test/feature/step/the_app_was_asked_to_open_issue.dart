// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:creators_bibliography/creators_bibliography.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../util/creators_bibliography_env.dart';

/// Usage: the app was asked to open issue {'Ashgrove #11'}
///
/// The navigator contract: `openIssue` with [title]'s id, exactly once,
/// and nothing else.
Future<void> theAppWasAskedToOpenIssue(
  WidgetTester tester,
  String title,
) async {
  final navigator = issuesNavigator();
  final id = IssueId(issueTitled(title).id);
  verify(() => navigator.openIssue(id)).called(1);
  verifyNoMoreInteractions(navigator);
}
