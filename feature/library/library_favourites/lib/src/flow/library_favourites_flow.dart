// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter/widgets.dart';
import 'package:library_favourites/src/di/di_initializer.dart';
import 'package:library_favourites/src/di/flow_scope.dart';
import 'package:library_favourites/src/flow/library_favourites_flow_state.dart';
import 'package:library_favourites/src/l10n/library_favourites_l10n.dart';
import 'package:library_favourites/src/navigator/library_favourites_navigator.dart';
import 'package:library_favourites/src/presentation/page/favourite_preview_page.dart';
import 'package:library_favourites/src/presentation/page/library_favourites_page.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';

/// The feature's only entry point (R4): a paged grid of favourites whose
/// preview opens inside the flow, and whose actions leave the feature
/// through [navigator].
///
/// The app builds it from a route with the navigator implementation from
/// its wiring; tests pass a mock.
class LibraryFavouritesFlow extends StatelessWidget {
  const LibraryFavouritesFlow({required this.navigator, super.key});

  final LibraryFavouritesNavigator navigator;

  @override
  Widget build(BuildContext context) => FeatureFlow<LibraryFavouritesFlowState>(
    flowInitializer: const LibraryFavouritesDIInitializer(),
    rootImports: libraryFavouritesRootImports,
    provide: (scope) =>
        scope.registerSingleton<LibraryFavouritesNavigator>(navigator),
    localizationsDelegates: const [LibraryFavouritesL10n.delegate],
    state: const LibraryFavouritesFlowState(),
    onGeneratePages: (state) => [
      const McFlowPage(name: 'list', child: LibraryFavouritesPage()),
      if (state.preview case final favourite?)
        McFlowPage(
          name: 'preview',
          arguments: favourite.id,
          child: FavouritePreviewPage(
            key: ValueKey(favourite.id),
            favourite: favourite,
          ),
        ),
    ],
  );
}
