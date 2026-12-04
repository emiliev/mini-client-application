// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:community_reviews/src/domain/model/review_id.dart';

/// What community_reviews needs from outside.
abstract interface class CommunityReviewsNavigator {
  /// Leaves the feature: open review.
  void openReview(ReviewId id);
}
