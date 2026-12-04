// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:discovery_trending/src/di/di_initializer.dart';
import 'package:discovery_trending/src/di/flow_scope.dart';
import 'package:discovery_trending/src/flow/discovery_trending_flow_state.dart';
import 'package:discovery_trending/src/l10n/discovery_trending_l10n.dart';
import 'package:discovery_trending/src/navigator/discovery_trending_navigator.dart';
import 'package:discovery_trending/src/presentation/page/discovery_trending_page.dart';
import 'package:discovery_trending/src/presentation/page/issue_preview_page.dart';
import 'package:flutter/widgets.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';

/// The feature's only entry point (R4): a paged grid of issues whose
/// preview opens inside the flow, and whose actions leave the feature
/// through [navigator].
///
/// The app builds it from a route with the navigator implementation from
/// its wiring; tests pass a mock.
class DiscoveryTrendingFlow extends StatelessWidget {
  const DiscoveryTrendingFlow({required this.navigator, super.key});

  final DiscoveryTrendingNavigator navigator;

  @override
  Widget build(BuildContext context) => FeatureFlow<DiscoveryTrendingFlowState>(
    flowInitializer: const DiscoveryTrendingDIInitializer(),
    rootImports: discoveryTrendingRootImports,
    provide: (scope) =>
        scope.registerSingleton<DiscoveryTrendingNavigator>(navigator),
    localizationsDelegates: const [DiscoveryTrendingL10n.delegate],
    state: const DiscoveryTrendingFlowState(),
    onGeneratePages: (state) => [
      const McFlowPage(name: 'list', child: DiscoveryTrendingPage()),
      if (state.preview case final issue?)
        McFlowPage(
          name: 'preview',
          arguments: issue.id,
          child: IssuePreviewPage(
            key: ValueKey(issue.id),
            issue: issue,
          ),
        ),
    ],
  );
}
