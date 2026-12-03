// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:library_reading_lists/src/domain/model/shelf.dart';
import 'package:library_reading_lists/src/l10n/library_reading_lists_l10n.dart';
import 'package:library_reading_lists/src/presentation/bloc/shelf_preview_bloc.dart';
import 'package:mc_ds_buttons/mc_ds_buttons.dart';
import 'package:mc_ds_layout/mc_ds_layout.dart';
import 'package:mc_ds_media/mc_ds_media.dart';
import 'package:mc_ds_navigation/mc_ds_navigation.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:mc_media/mc_media.dart';

/// Key of the preview's title (the shelf's name), for tests.
const shelfPreviewTitleKey = ValueKey<String>(
  'library_reading_lists.preview.title',
);

/// Key of the preview's shelf art, for tests.
const shelfPreviewArtKey = ValueKey<String>(
  'library_reading_lists.preview.art',
);

/// The in-flow preview of one shelf (a flow page, not a route): its art,
/// its name and its actions, each of which leaves the feature. The
/// flow keys it by the shelf's id, so another shelf gets a new page
/// and blocs.
class ShelfPreviewPage extends StatelessWidget {
  const ShelfPreviewPage({required this.shelf, super.key});

  /// The flow state's selection.
  final Shelf shelf;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => context.di<ShelfPreviewBloc>(parameter: shelf),
      child: const _ShelfPreviewContent(),
    );
  }
}

class _ShelfPreviewContent extends StatelessWidget {
  const _ShelfPreviewContent();

  @override
  Widget build(BuildContext context) {
    final l10n = LibraryReadingListsL10n.of(context);
    return BlocBuilder<ShelfPreviewBloc, Shelf>(
      builder: (context, shelf) => Scaffold(
        appBar: McAppBar(
          title: shelf.name,
          titleKey: shelfPreviewTitleKey,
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
                    key: shelfPreviewArtKey,
                    image: shelf.cover,
                    variant: ImageVariant.portraitLarge,
                  ),
                  const McGap.lg(),
                  McButton(
                    label: l10n.libraryReadingListsPreviewOpenDetails,
                    expand: true,
                    onPressed: () => context.read<ShelfPreviewBloc>().add(
                      const ShelfPreviewEvent.openDetails(),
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
