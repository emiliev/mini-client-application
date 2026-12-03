// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:stories_list/stories_list.dart';

import '../util/stories_list_env.dart';

/// Usage: the app was asked to open story {'Hollow Echo'}
///
/// The navigator contract: `openStory` with [title]'s id, exactly once,
/// and nothing else.
Future<void> theAppWasAskedToOpenStory(
  WidgetTester tester,
  String title,
) async {
  final navigator = storiesNavigator();
  final id = StoryId(storyTitled(title).id);
  verify(() => navigator.openStory(id)).called(1);
  verifyNoMoreInteractions(navigator);
}
