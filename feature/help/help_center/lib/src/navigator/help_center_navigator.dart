// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:help_center/src/domain/model/topic_id.dart';

/// What help_center needs from outside.
abstract interface class HelpCenterNavigator {
  /// Leaves the feature: openTopic.
  void openTopic(TopicId id);
}
