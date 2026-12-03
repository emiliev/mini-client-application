// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:stories_search/stories_search.dart';

import '../util/stories_search_env.dart';

/// Usage: the app was asked to open story {'The Glass Debt'}
///
/// The navigator contract: `openStory` with [title]'s id (from the fixture
/// cast), exactly once, and nothing else.
Future<void> theAppWasAskedToOpenStory(
  WidgetTester tester,
  String title,
) async {
  final navigator = searchNavigator();
  verify(
    () => navigator.openStory(StoryId(storyTitled(title).id)),
  ).called(1);
  verifyNoMoreInteractions(navigator);
}
