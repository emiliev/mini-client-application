// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter/widgets.dart';
import 'package:library_reading_lists/src/di/di_initializer.dart';
import 'package:library_reading_lists/src/di/flow_scope.dart';
import 'package:library_reading_lists/src/flow/library_reading_lists_flow_state.dart';
import 'package:library_reading_lists/src/l10n/library_reading_lists_l10n.dart';
import 'package:library_reading_lists/src/navigator/library_reading_lists_navigator.dart';
import 'package:library_reading_lists/src/presentation/page/library_reading_lists_page.dart';
import 'package:library_reading_lists/src/presentation/page/shelf_preview_page.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';

/// The feature's only entry point (R4): a paged grid of shelves whose
/// preview opens inside the flow, and whose actions leave the feature
/// through [navigator].
///
/// The app builds it from a route with the navigator implementation from
/// its wiring; tests pass a mock.
class LibraryReadingListsFlow extends StatelessWidget {
  const LibraryReadingListsFlow({required this.navigator, super.key});

  final LibraryReadingListsNavigator navigator;

  @override
  Widget build(BuildContext context) =>
      FeatureFlow<LibraryReadingListsFlowState>(
        flowInitializer: const LibraryReadingListsDIInitializer(),
        rootImports: libraryReadingListsRootImports,
        provide: (scope) =>
            scope.registerSingleton<LibraryReadingListsNavigator>(navigator),
        localizationsDelegates: const [LibraryReadingListsL10n.delegate],
        state: const LibraryReadingListsFlowState(),
        onGeneratePages: (state) => [
          const McFlowPage(name: 'list', child: LibraryReadingListsPage()),
          if (state.preview case final shelf?)
            McFlowPage(
              name: 'preview',
              arguments: shelf.id,
              child: ShelfPreviewPage(
                key: ValueKey(shelf.id),
                shelf: shelf,
              ),
            ),
        ],
      );
}
