// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:library_favourites/src/domain/model/favourite.dart';
import 'package:library_favourites/src/l10n/library_favourites_l10n.dart';
import 'package:library_favourites/src/presentation/bloc/favourite_preview_bloc.dart';
import 'package:mc_ds_buttons/mc_ds_buttons.dart';
import 'package:mc_ds_layout/mc_ds_layout.dart';
import 'package:mc_ds_media/mc_ds_media.dart';
import 'package:mc_ds_navigation/mc_ds_navigation.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:mc_media/mc_media.dart';

/// Key of the preview's title (the favourite's title), for tests.
const favouritePreviewTitleKey = ValueKey<String>(
  'library_favourites.preview.title',
);

/// Key of the preview's favourite art, for tests.
const favouritePreviewArtKey = ValueKey<String>(
  'library_favourites.preview.art',
);

/// The in-flow preview of one favourite (a flow page, not a route): its art,
/// its title and its actions, each of which leaves the feature. The
/// flow keys it by the favourite's id, so another favourite gets a new page
/// and blocs.
class FavouritePreviewPage extends StatelessWidget {
  const FavouritePreviewPage({required this.favourite, super.key});

  /// The flow state's selection.
  final Favourite favourite;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          context.di<FavouritePreviewBloc>(parameter: favourite),
      child: const _FavouritePreviewContent(),
    );
  }
}

class _FavouritePreviewContent extends StatelessWidget {
  const _FavouritePreviewContent();

  @override
  Widget build(BuildContext context) {
    final l10n = LibraryFavouritesL10n.of(context);
    return BlocBuilder<FavouritePreviewBloc, Favourite>(
      builder: (context, favourite) => Scaffold(
        appBar: McAppBar(
          title: favourite.title,
          titleKey: favouritePreviewTitleKey,
        ),
        body: ListView(
          padding: McInsets.vertical,
          children: [
            Padding(
              padding: McInsets.horizontal,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  McImage(
                    key: favouritePreviewArtKey,
                    image: favourite.cover,
                    variant: ImageVariant.portraitLarge,
                  ),
                  const McGap.lg(),
                  McButton(
                    label: l10n.libraryFavouritesPreviewOpenDetails,
                    expand: true,
                    onPressed: () => context.read<FavouritePreviewBloc>().add(
                      const FavouritePreviewEvent.openDetails(),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
