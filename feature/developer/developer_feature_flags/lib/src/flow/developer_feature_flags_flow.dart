// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:developer_feature_flags/src/di/di_initializer.dart';
import 'package:developer_feature_flags/src/di/flow_scope.dart';
import 'package:developer_feature_flags/src/domain/developer_feature_flags_analytics.dart';
import 'package:developer_feature_flags/src/flow/developer_feature_flags_flow_state.dart';
import 'package:developer_feature_flags/src/l10n/developer_feature_flags_l10n.dart';
import 'package:developer_feature_flags/src/navigator/developer_feature_flags_navigator.dart';
import 'package:developer_feature_flags/src/presentation/page/developer_feature_flags_page.dart';
import 'package:flutter/widgets.dart';
import 'package:mc_analytics/mc_analytics.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:mc_monitoring/mc_monitoring.dart';

/// The feature's only entry point (R4): the settings pages of developer_feature_flags.
///
/// The app builds it from a route with the navigator implementation from
/// its wiring; tests pass a mock.
///
/// Immutable after creation: the flow reads [navigator] once, when its
/// scope opens.
class DeveloperFeatureFlagsFlow extends StatelessWidget {
  const DeveloperFeatureFlagsFlow({required this.navigator, super.key});

  final DeveloperFeatureFlagsNavigator navigator;

  @override
  Widget build(BuildContext context) =>
      FeatureFlow<DeveloperFeatureFlagsFlowState>(
        flowInitializer: const DeveloperFeatureFlagsDIInitializer(),
        rootImports: developerFeatureFlagsRootImports,
        provide: (scope) =>
            scope.registerSingleton<DeveloperFeatureFlagsNavigator>(navigator),
        localizationsDelegates: const [DeveloperFeatureFlagsL10n.delegate],
        // The flow's page is a screen: resolved inside the flow, without a
        // dependency on the host route (F-0056 §4).
        observers: [
          AnalyticsFlowObserver(
            (context) => context.di<AnalyticsTracker>(),
            host: (context) => FlowScope.read(context).outerRoute,
          ),
        ],
        state: const DeveloperFeatureFlagsFlowState(),
        onGeneratePages: (state) => const [
          McFlowPage(
            name: developerFeatureFlagsScreen,
            child: DeveloperFeatureFlagsPage(),
          ),
        ],
      );
}
