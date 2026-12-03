// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter/widgets.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:series_details/src/di/di_initializer.dart';
import 'package:series_details/src/di/flow_scope.dart';
import 'package:series_details/src/domain/model/run_id.dart';
import 'package:series_details/src/flow/series_details_flow_state.dart';
import 'package:series_details/src/l10n/series_details_l10n.dart';
import 'package:series_details/src/navigator/series_details_navigator.dart';
import 'package:series_details/src/presentation/page/run_details_page.dart';

/// The feature's only entry point (R4): one run's page in sections,
/// whose actions leave the feature through [navigator].
///
/// The app builds it from a route with the navigator implementation from
/// its wiring; tests pass a mock. It starts from the id alone (plan 01 §4.4).
///
/// Immutable after creation: the flow reads [navigator] and [runId] once,
/// when its scope opens (`provide:` runs once per flow instance). A rebuild
/// with a different navigator keeps the first one; a different [runId]
/// builds a new flow (its `FeatureFlow` is keyed by it), with a fresh scope,
/// state and first page.
class SeriesDetailsFlow extends StatelessWidget {
  const SeriesDetailsFlow({
    required this.navigator,
    required this.runId,
    super.key,
  });

  final SeriesDetailsNavigator navigator;

  /// The run to show.
  final RunId runId;

  @override
  Widget build(BuildContext context) => FeatureFlow<SeriesDetailsFlowState>(
    key: ValueKey(runId),
    flowInitializer: const SeriesDetailsDIInitializer(),
    rootImports: seriesDetailsRootImports,
    provide: (scope) =>
        scope.registerSingleton<SeriesDetailsNavigator>(navigator),
    localizationsDelegates: const [SeriesDetailsL10n.delegate],
    state: SeriesDetailsFlowState(runId: runId),
    onGeneratePages: (state) => [
      McFlowPage(
        name: 'details',
        arguments: state.runId,
        child: const RunDetailsPage(),
      ),
    ],
  );
}
