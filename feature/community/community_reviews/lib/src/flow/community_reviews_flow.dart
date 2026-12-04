// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:community_reviews/src/di/di_initializer.dart';
import 'package:community_reviews/src/di/flow_scope.dart';
import 'package:community_reviews/src/flow/community_reviews_flow_state.dart';
import 'package:community_reviews/src/l10n/community_reviews_l10n.dart';
import 'package:community_reviews/src/navigator/community_reviews_navigator.dart';
import 'package:community_reviews/src/presentation/page/community_reviews_page.dart';
import 'package:community_reviews/src/presentation/page/review_preview_page.dart';
import 'package:flutter/widgets.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';

/// The feature's only entry point (R4): a paged grid of reviews whose
/// preview opens inside the flow, and whose actions leave the feature
/// through [navigator].
///
/// The app builds it from a route with the navigator implementation from
/// its wiring; tests pass a mock.
class CommunityReviewsFlow extends StatelessWidget {
  const CommunityReviewsFlow({required this.navigator, super.key});

  final CommunityReviewsNavigator navigator;

  @override
  Widget build(BuildContext context) => FeatureFlow<CommunityReviewsFlowState>(
    flowInitializer: const CommunityReviewsDIInitializer(),
    rootImports: communityReviewsRootImports,
    provide: (scope) =>
        scope.registerSingleton<CommunityReviewsNavigator>(navigator),
    localizationsDelegates: const [CommunityReviewsL10n.delegate],
    state: const CommunityReviewsFlowState(),
    onGeneratePages: (state) => [
      const McFlowPage(name: 'list', child: CommunityReviewsPage()),
      if (state.preview case final review?)
        McFlowPage(
          name: 'preview',
          arguments: review.id,
          child: ReviewPreviewPage(
            key: ValueKey(review.id),
            review: review,
          ),
        ),
    ],
  );
}
