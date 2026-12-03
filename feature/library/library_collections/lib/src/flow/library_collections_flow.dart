// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter/widgets.dart';
import 'package:library_collections/src/di/di_initializer.dart';
import 'package:library_collections/src/di/flow_scope.dart';
import 'package:library_collections/src/flow/library_collections_flow_state.dart';
import 'package:library_collections/src/l10n/library_collections_l10n.dart';
import 'package:library_collections/src/navigator/library_collections_navigator.dart';
import 'package:library_collections/src/presentation/page/library_collections_page.dart';
import 'package:library_collections/src/presentation/page/volume_preview_page.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';

/// The feature's only entry point (R4): a paged grid of volumes whose
/// preview opens inside the flow, and whose actions leave the feature
/// through [navigator].
///
/// The app builds it from a route with the navigator implementation from
/// its wiring; tests pass a mock.
class LibraryCollectionsFlow extends StatelessWidget {
  const LibraryCollectionsFlow({required this.navigator, super.key});

  final LibraryCollectionsNavigator navigator;

  @override
  Widget build(BuildContext context) =>
      FeatureFlow<LibraryCollectionsFlowState>(
        flowInitializer: const LibraryCollectionsDIInitializer(),
        rootImports: libraryCollectionsRootImports,
        provide: (scope) =>
            scope.registerSingleton<LibraryCollectionsNavigator>(navigator),
        localizationsDelegates: const [LibraryCollectionsL10n.delegate],
        state: const LibraryCollectionsFlowState(),
        onGeneratePages: (state) => [
          const McFlowPage(name: 'list', child: LibraryCollectionsPage()),
          if (state.preview case final volume?)
            McFlowPage(
              name: 'preview',
              arguments: volume.id,
              child: VolumePreviewPage(
                key: ValueKey(volume.id),
                volume: volume,
              ),
            ),
        ],
      );
}
