// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';

import '../util/stories_list_env.dart';

/// Usage: the stories list shows {40} stories
///
/// The grid's item count: every loaded story, on screen or not.
Future<void> theStoriesListShowsStories(
  WidgetTester tester,
  int count,
) async => expect(storiesShown(tester), count);
