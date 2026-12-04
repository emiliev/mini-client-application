// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:community_reviews/src/domain/model/review_dto.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_api_client/mc_api_client.dart';
import 'package:retrofit/retrofit.dart';

part 'community_reviews_api.g.dart';

/// The feature's own retrofit API on the shared `Dio` (Tide: one per
/// feature). The `Dio` comes from the root container (a `RootImport`).
///
/// Paths are relative (no leading `/`): `AppConfig.apiBaseUrl` ends with `/`.
@injectable
@RestApi()
abstract class CommunityReviewsApi {
  @factoryMethod
  factory CommunityReviewsApi(Dio dio) = _CommunityReviewsApi;

  @GET('v1/reviews')
  Future<ApiPage<ReviewDto>> getReviews({
    @Query('offset') int offset = 0,
    @Query('limit') int limit = 20,
  });
}
