// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:comics_search/comics_search.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../util/comics_search_env.dart';

/// Usage: the app was asked to open issue {'Ashgrove #11'}
///
/// The navigator contract: `openIssue` with [title]'s id (from the fixture
/// cast), exactly once, and nothing else.
Future<void> theAppWasAskedToOpenIssue(
  WidgetTester tester,
  String title,
) async {
  final navigator = searchNavigator();
  verify(
    () => navigator.openIssue(IssueId(issueTitled(title).id)),
  ).called(1);
  verifyNoMoreInteractions(navigator);
}
