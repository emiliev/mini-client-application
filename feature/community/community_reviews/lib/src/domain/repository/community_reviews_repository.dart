// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:community_reviews/src/domain/api/community_reviews_api.dart';
import 'package:community_reviews/src/domain/model/review.dart';
import 'package:community_reviews/src/domain/model/review_mapper.dart';
import 'package:community_reviews/src/domain/model/reviews_query.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_api_client/mc_api_client.dart';
import 'package:mc_api_errors/mc_api_errors.dart';
import 'package:mc_paging/mc_paging.dart';
import 'package:mc_prelude/mc_prelude.dart';

/// Pages of reviews as values, never exceptions. Stateless (Tide): what
/// the user selected lives in the flow state, not here.
@injectable
class CommunityReviewsRepository {
  const CommunityReviewsRepository(this._api);

  final CommunityReviewsApi _api;

  Future<Result<Page<Review>, ApiFailure>> fetchPage(ReviewsQuery q) => apiCall(
    () async => (await _api.getReviews(
      offset: q.offset,
      limit: q.limit,
    )).toDomain(),
  );
}
