// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:stories_list/src/domain/model/story_id.dart';

/// What stories_list needs from outside.
abstract interface class StoriesListNavigator {
  /// Leaves the feature: open story.
  void openStory(StoryId id);
}
