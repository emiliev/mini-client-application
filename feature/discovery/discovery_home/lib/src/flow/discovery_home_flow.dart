// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:discovery_home/src/di/di_initializer.dart';
import 'package:discovery_home/src/di/flow_scope.dart';
import 'package:discovery_home/src/domain/model/discovery_home_analytics.dart';
import 'package:discovery_home/src/flow/discovery_home_flow_state.dart';
import 'package:discovery_home/src/l10n/discovery_home_l10n.dart';
import 'package:discovery_home/src/navigator/discovery_home_navigator.dart';
import 'package:discovery_home/src/presentation/page/discovery_home_page.dart';
import 'package:flutter/widgets.dart';
import 'package:mc_analytics/mc_analytics.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:mc_monitoring/mc_monitoring.dart';

/// The feature's only entry point (R4): the discovery home in independent sections, whose items leave the feature through
/// [navigator].
///
/// The app builds it from a route with the navigator implementation from its
/// wiring; tests pass a mock.
///
/// Immutable after creation: the flow reads [navigator] once, when its
/// scope opens (`provide:` runs once per flow instance).
class DiscoveryHomeFlow extends StatelessWidget {
  const DiscoveryHomeFlow({
    required this.navigator,
    super.key,
  });

  final DiscoveryHomeNavigator navigator;

  @override
  Widget build(BuildContext context) => FeatureFlow<DiscoveryHomeFlowState>(
    flowInitializer: const DiscoveryHomeDIInitializer(),
    rootImports: discoveryHomeRootImports,
    provide: (scope) =>
        scope.registerSingleton<DiscoveryHomeNavigator>(navigator),
    localizationsDelegates: const [DiscoveryHomeL10n.delegate],
    // The flow's pages are screens (P-103): resolved inside the flow.
    observers: [
      AnalyticsFlowObserver(
        (context) => context.di<AnalyticsTracker>(),
        // Without a dependency on the host route (F-0056 §4).
        host: (context) => FlowScope.read(context).outerRoute,
      ),
    ],
    state: const DiscoveryHomeFlowState(),
    onGeneratePages: (state) => [
      const McFlowPage(name: discoveryHomeScreen, child: DiscoveryHomePage()),
    ],
  );
}
