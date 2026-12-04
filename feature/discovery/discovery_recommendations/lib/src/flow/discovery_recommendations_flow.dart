// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:discovery_recommendations/src/di/di_initializer.dart';
import 'package:discovery_recommendations/src/di/flow_scope.dart';
import 'package:discovery_recommendations/src/flow/discovery_recommendations_flow_state.dart';
import 'package:discovery_recommendations/src/l10n/discovery_recommendations_l10n.dart';
import 'package:discovery_recommendations/src/navigator/discovery_recommendations_navigator.dart';
import 'package:discovery_recommendations/src/presentation/page/discovery_recommendations_page.dart';
import 'package:discovery_recommendations/src/presentation/page/run_preview_page.dart';
import 'package:flutter/widgets.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';

/// The feature's only entry point (R4): a paged grid of runs whose
/// preview opens inside the flow, and whose actions leave the feature
/// through [navigator].
///
/// The app builds it from a route with the navigator implementation from
/// its wiring; tests pass a mock.
class DiscoveryRecommendationsFlow extends StatelessWidget {
  const DiscoveryRecommendationsFlow({required this.navigator, super.key});

  final DiscoveryRecommendationsNavigator navigator;

  @override
  Widget build(BuildContext context) =>
      FeatureFlow<DiscoveryRecommendationsFlowState>(
        flowInitializer: const DiscoveryRecommendationsDIInitializer(),
        rootImports: discoveryRecommendationsRootImports,
        provide: (scope) => scope
            .registerSingleton<DiscoveryRecommendationsNavigator>(navigator),
        localizationsDelegates: const [DiscoveryRecommendationsL10n.delegate],
        state: const DiscoveryRecommendationsFlowState(),
        onGeneratePages: (state) => [
          const McFlowPage(name: 'list', child: DiscoveryRecommendationsPage()),
          if (state.preview case final run?)
            McFlowPage(
              name: 'preview',
              arguments: run.id,
              child: RunPreviewPage(
                key: ValueKey(run.id),
                run: run,
              ),
            ),
        ],
      );
}
