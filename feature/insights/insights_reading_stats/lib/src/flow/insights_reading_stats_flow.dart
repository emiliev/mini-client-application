// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter/widgets.dart';
import 'package:insights_reading_stats/src/di/di_initializer.dart';
import 'package:insights_reading_stats/src/di/flow_scope.dart';
import 'package:insights_reading_stats/src/domain/model/insights_reading_stats_analytics.dart';
import 'package:insights_reading_stats/src/flow/insights_reading_stats_flow_state.dart';
import 'package:insights_reading_stats/src/l10n/insights_reading_stats_l10n.dart';
import 'package:insights_reading_stats/src/navigator/insights_reading_stats_navigator.dart';
import 'package:insights_reading_stats/src/presentation/page/insights_reading_stats_page.dart';
import 'package:mc_analytics/mc_analytics.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:mc_monitoring/mc_monitoring.dart';

/// The feature's only entry point (R4): the insights reading stats in independent sections, whose items leave the feature through
/// [navigator].
///
/// The app builds it from a route with the navigator implementation from its
/// wiring; tests pass a mock.
///
/// Immutable after creation: the flow reads [navigator] once, when its
/// scope opens (`provide:` runs once per flow instance).
class InsightsReadingStatsFlow extends StatelessWidget {
  const InsightsReadingStatsFlow({
    required this.navigator,
    super.key,
  });

  final InsightsReadingStatsNavigator navigator;

  @override
  Widget build(BuildContext context) =>
      FeatureFlow<InsightsReadingStatsFlowState>(
        flowInitializer: const InsightsReadingStatsDIInitializer(),
        rootImports: insightsReadingStatsRootImports,
        provide: (scope) =>
            scope.registerSingleton<InsightsReadingStatsNavigator>(navigator),
        localizationsDelegates: const [InsightsReadingStatsL10n.delegate],
        // The flow's pages are screens (P-103): resolved inside the flow.
        observers: [
          AnalyticsFlowObserver(
            (context) => context.di<AnalyticsTracker>(),
            // Without a dependency on the host route (F-0056 §4).
            host: (context) => FlowScope.read(context).outerRoute,
          ),
        ],
        state: const InsightsReadingStatsFlowState(),
        onGeneratePages: (state) => [
          const McFlowPage(
            name: insightsReadingStatsScreen,
            child: InsightsReadingStatsPage(),
          ),
        ],
      );
}
