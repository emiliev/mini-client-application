// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter/widgets.dart';
import 'package:mc_analytics/mc_analytics.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:mc_monitoring/mc_monitoring.dart';
import 'package:series_progress/src/di/di_initializer.dart';
import 'package:series_progress/src/di/flow_scope.dart';
import 'package:series_progress/src/domain/model/series_progress_analytics.dart';
import 'package:series_progress/src/flow/series_progress_flow_state.dart';
import 'package:series_progress/src/l10n/series_progress_l10n.dart';
import 'package:series_progress/src/navigator/series_progress_navigator.dart';
import 'package:series_progress/src/presentation/page/series_progress_page.dart';

/// The feature's only entry point (R4): the series progress in independent sections, whose items leave the feature through
/// [navigator].
///
/// The app builds it from a route with the navigator implementation from its
/// wiring; tests pass a mock.
///
/// Immutable after creation: the flow reads [navigator] once, when its
/// scope opens (`provide:` runs once per flow instance).
class SeriesProgressFlow extends StatelessWidget {
  const SeriesProgressFlow({
    required this.navigator,
    super.key,
  });

  final SeriesProgressNavigator navigator;

  @override
  Widget build(BuildContext context) => FeatureFlow<SeriesProgressFlowState>(
    flowInitializer: const SeriesProgressDIInitializer(),
    rootImports: seriesProgressRootImports,
    provide: (scope) =>
        scope.registerSingleton<SeriesProgressNavigator>(navigator),
    localizationsDelegates: const [SeriesProgressL10n.delegate],
    // The flow's pages are screens (P-103): resolved inside the flow.
    observers: [
      AnalyticsFlowObserver(
        (context) => context.di<AnalyticsTracker>(),
        // Without a dependency on the host route (F-0056 §4).
        host: (context) => FlowScope.read(context).outerRoute,
      ),
    ],
    state: const SeriesProgressFlowState(),
    onGeneratePages: (state) => [
      const McFlowPage(name: seriesProgressScreen, child: SeriesProgressPage()),
    ],
  );
}
