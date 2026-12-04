// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:community_review_compose/src/di/di_initializer.dart';
import 'package:community_review_compose/src/di/flow_scope.dart';
import 'package:community_review_compose/src/domain/model/review_id.dart';
import 'package:community_review_compose/src/flow/community_review_compose_flow_state.dart';
import 'package:community_review_compose/src/l10n/community_review_compose_l10n.dart';
import 'package:community_review_compose/src/navigator/community_review_compose_navigator.dart';
import 'package:community_review_compose/src/presentation/page/community_review_compose_step_page.dart';
import 'package:flutter/widgets.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';

/// The feature's only entry point (R4): Write a review, rating, text, spoiler flag (synthesised from the catalogue, resource reviews).
///
/// Immutable after creation: the flow reads its arguments once, when its
/// scope opens.
class CommunityReviewComposeFlow extends StatelessWidget {
  const CommunityReviewComposeFlow({
    required this.navigator,
    required this.onComplete,
    super.key,
  });

  final CommunityReviewComposeNavigator navigator;

  /// The flow's result. Called at most once.
  final ValueChanged<ReviewId?> onComplete;

  @override
  Widget build(BuildContext context) =>
      FeatureFlow<CommunityReviewComposeFlowState>(
        flowInitializer: const CommunityReviewComposeDIInitializer(),
        rootImports: communityReviewComposeRootImports,
        provide: (scope) =>
            scope.registerSingleton<CommunityReviewComposeNavigator>(navigator),
        localizationsDelegates: const [CommunityReviewComposeL10n.delegate],
        state: const CommunityReviewComposeFlowState(),
        onComplete: (result) => onComplete(result as ReviewId?),
        onGeneratePages: (state) => [
          const McFlowPage(
            name: 'headline',
            child: CommunityReviewComposeStepPage(step: 0),
          ),
          if (state.step >= 1)
            const McFlowPage(
              name: 'body',
              child: CommunityReviewComposeStepPage(step: 1),
            ),
          if (state.step >= 2)
            const McFlowPage(
              name: 'review',
              child: CommunityReviewComposeStepPage(step: 2),
            ),
        ],
      );
}
