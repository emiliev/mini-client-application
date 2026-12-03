// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter/widgets.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:series_list/src/di/di_initializer.dart';
import 'package:series_list/src/di/flow_scope.dart';
import 'package:series_list/src/flow/series_list_flow_state.dart';
import 'package:series_list/src/l10n/series_list_l10n.dart';
import 'package:series_list/src/navigator/series_list_navigator.dart';
import 'package:series_list/src/presentation/page/run_preview_page.dart';
import 'package:series_list/src/presentation/page/series_list_page.dart';

/// The feature's only entry point (R4): a paged grid of runs whose
/// preview opens inside the flow, and whose actions leave the feature
/// through [navigator].
///
/// The app builds it from a route with the navigator implementation from
/// its wiring; tests pass a mock.
class SeriesListFlow extends StatelessWidget {
  const SeriesListFlow({required this.navigator, super.key});

  final SeriesListNavigator navigator;

  @override
  Widget build(BuildContext context) => FeatureFlow<SeriesListFlowState>(
    flowInitializer: const SeriesListDIInitializer(),
    rootImports: seriesListRootImports,
    provide: (scope) => scope.registerSingleton<SeriesListNavigator>(navigator),
    localizationsDelegates: const [SeriesListL10n.delegate],
    state: const SeriesListFlowState(),
    onGeneratePages: (state) => [
      const McFlowPage(name: 'list', child: SeriesListPage()),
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
