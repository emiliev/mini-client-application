// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter/widgets.dart';
import 'package:library_collection_stats/src/di/di_initializer.dart';
import 'package:library_collection_stats/src/di/flow_scope.dart';
import 'package:library_collection_stats/src/domain/model/library_collection_stats_analytics.dart';
import 'package:library_collection_stats/src/flow/library_collection_stats_flow_state.dart';
import 'package:library_collection_stats/src/l10n/library_collection_stats_l10n.dart';
import 'package:library_collection_stats/src/navigator/library_collection_stats_navigator.dart';
import 'package:library_collection_stats/src/presentation/page/library_collection_stats_page.dart';
import 'package:mc_analytics/mc_analytics.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:mc_monitoring/mc_monitoring.dart';

/// The feature's only entry point (R4): the library collection stats in independent sections, whose items leave the feature through
/// [navigator].
///
/// The app builds it from a route with the navigator implementation from its
/// wiring; tests pass a mock.
///
/// Immutable after creation: the flow reads [navigator] once, when its
/// scope opens (`provide:` runs once per flow instance).
class LibraryCollectionStatsFlow extends StatelessWidget {
  const LibraryCollectionStatsFlow({
    required this.navigator,
    super.key,
  });

  final LibraryCollectionStatsNavigator navigator;

  @override
  Widget build(BuildContext context) =>
      FeatureFlow<LibraryCollectionStatsFlowState>(
        flowInitializer: const LibraryCollectionStatsDIInitializer(),
        rootImports: libraryCollectionStatsRootImports,
        provide: (scope) =>
            scope.registerSingleton<LibraryCollectionStatsNavigator>(navigator),
        localizationsDelegates: const [LibraryCollectionStatsL10n.delegate],
        // The flow's pages are screens (P-103): resolved inside the flow.
        observers: [
          AnalyticsFlowObserver(
            (context) => context.di<AnalyticsTracker>(),
            // Without a dependency on the host route (F-0056 §4).
            host: (context) => FlowScope.read(context).outerRoute,
          ),
        ],
        state: const LibraryCollectionStatsFlowState(),
        onGeneratePages: (state) => [
          const McFlowPage(
            name: libraryCollectionStatsScreen,
            child: LibraryCollectionStatsPage(),
          ),
        ],
      );
}
