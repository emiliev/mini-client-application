// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:stories_search/src/domain/model/story_id.dart';

/// What stories_search needs from outside.
abstract interface class StoriesSearchNavigator {
  /// Leaves the feature: openStory.
  void openStory(StoryId id);
}
