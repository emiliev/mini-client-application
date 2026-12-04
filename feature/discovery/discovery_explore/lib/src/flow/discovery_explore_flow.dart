// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:discovery_explore/src/di/di_initializer.dart';
import 'package:discovery_explore/src/di/flow_scope.dart';
import 'package:discovery_explore/src/domain/model/discovery_explore_analytics.dart';
import 'package:discovery_explore/src/flow/discovery_explore_flow_state.dart';
import 'package:discovery_explore/src/l10n/discovery_explore_l10n.dart';
import 'package:discovery_explore/src/navigator/discovery_explore_navigator.dart';
import 'package:discovery_explore/src/presentation/page/discovery_explore_page.dart';
import 'package:flutter/widgets.dart';
import 'package:mc_analytics/mc_analytics.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:mc_monitoring/mc_monitoring.dart';

/// The feature's only entry point (R4): the discovery explore in independent sections, whose items leave the feature through
/// [navigator].
///
/// The app builds it from a route with the navigator implementation from its
/// wiring; tests pass a mock.
///
/// Immutable after creation: the flow reads [navigator] once, when its
/// scope opens (`provide:` runs once per flow instance).
class DiscoveryExploreFlow extends StatelessWidget {
  const DiscoveryExploreFlow({
    required this.navigator,
    super.key,
  });

  final DiscoveryExploreNavigator navigator;

  @override
  Widget build(BuildContext context) => FeatureFlow<DiscoveryExploreFlowState>(
    flowInitializer: const DiscoveryExploreDIInitializer(),
    rootImports: discoveryExploreRootImports,
    provide: (scope) =>
        scope.registerSingleton<DiscoveryExploreNavigator>(navigator),
    localizationsDelegates: const [DiscoveryExploreL10n.delegate],
    // The flow's pages are screens (P-103): resolved inside the flow.
    observers: [
      AnalyticsFlowObserver(
        (context) => context.di<AnalyticsTracker>(),
        // Without a dependency on the host route (F-0056 §4).
        host: (context) => FlowScope.read(context).outerRoute,
      ),
    ],
    state: const DiscoveryExploreFlowState(),
    onGeneratePages: (state) => [
      const McFlowPage(
        name: discoveryExploreScreen,
        child: DiscoveryExplorePage(),
      ),
    ],
  );
}
