// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:community_comments/src/domain/model/comment_id.dart';

/// What community_comments needs from outside.
abstract interface class CommunityCommentsNavigator {
  /// Leaves the feature: open comment.
  void openComment(CommentId id);
}
