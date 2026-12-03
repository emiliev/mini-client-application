// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter/widgets.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:stories_arcs/src/di/di_initializer.dart';
import 'package:stories_arcs/src/di/flow_scope.dart';
import 'package:stories_arcs/src/flow/stories_arcs_flow_state.dart';
import 'package:stories_arcs/src/l10n/stories_arcs_l10n.dart';
import 'package:stories_arcs/src/navigator/stories_arcs_navigator.dart';
import 'package:stories_arcs/src/presentation/page/arc_preview_page.dart';
import 'package:stories_arcs/src/presentation/page/stories_arcs_page.dart';

/// The feature's only entry point (R4): a paged grid of arcs whose
/// preview opens inside the flow, and whose actions leave the feature
/// through [navigator].
///
/// The app builds it from a route with the navigator implementation from
/// its wiring; tests pass a mock.
class StoriesArcsFlow extends StatelessWidget {
  const StoriesArcsFlow({required this.navigator, super.key});

  final StoriesArcsNavigator navigator;

  @override
  Widget build(BuildContext context) => FeatureFlow<StoriesArcsFlowState>(
    flowInitializer: const StoriesArcsDIInitializer(),
    rootImports: storiesArcsRootImports,
    provide: (scope) =>
        scope.registerSingleton<StoriesArcsNavigator>(navigator),
    localizationsDelegates: const [StoriesArcsL10n.delegate],
    state: const StoriesArcsFlowState(),
    onGeneratePages: (state) => [
      const McFlowPage(name: 'list', child: StoriesArcsPage()),
      if (state.preview case final arc?)
        McFlowPage(
          name: 'preview',
          arguments: arc.id,
          child: ArcPreviewPage(
            key: ValueKey(arc.id),
            arc: arc,
          ),
        ),
    ],
  );
}
