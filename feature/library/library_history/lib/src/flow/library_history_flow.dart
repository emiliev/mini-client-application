// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter/widgets.dart';
import 'package:library_history/src/di/di_initializer.dart';
import 'package:library_history/src/di/flow_scope.dart';
import 'package:library_history/src/flow/library_history_flow_state.dart';
import 'package:library_history/src/l10n/library_history_l10n.dart';
import 'package:library_history/src/navigator/library_history_navigator.dart';
import 'package:library_history/src/presentation/page/library_history_page.dart';
import 'package:library_history/src/presentation/page/visit_preview_page.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';

/// The feature's only entry point (R4): a paged grid of visits whose
/// preview opens inside the flow, and whose actions leave the feature
/// through [navigator].
///
/// The app builds it from a route with the navigator implementation from
/// its wiring; tests pass a mock.
class LibraryHistoryFlow extends StatelessWidget {
  const LibraryHistoryFlow({required this.navigator, super.key});

  final LibraryHistoryNavigator navigator;

  @override
  Widget build(BuildContext context) => FeatureFlow<LibraryHistoryFlowState>(
    flowInitializer: const LibraryHistoryDIInitializer(),
    rootImports: libraryHistoryRootImports,
    provide: (scope) =>
        scope.registerSingleton<LibraryHistoryNavigator>(navigator),
    localizationsDelegates: const [LibraryHistoryL10n.delegate],
    state: const LibraryHistoryFlowState(),
    onGeneratePages: (state) => [
      const McFlowPage(name: 'list', child: LibraryHistoryPage()),
      if (state.preview case final visit?)
        McFlowPage(
          name: 'preview',
          arguments: visit.id,
          child: VisitPreviewPage(
            key: ValueKey(visit.id),
            visit: visit,
          ),
        ),
    ],
  );
}
