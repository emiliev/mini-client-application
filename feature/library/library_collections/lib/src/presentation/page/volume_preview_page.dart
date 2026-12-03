// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:library_collections/src/domain/model/volume.dart';
import 'package:library_collections/src/l10n/library_collections_l10n.dart';
import 'package:library_collections/src/presentation/bloc/volume_preview_bloc.dart';
import 'package:mc_ds_buttons/mc_ds_buttons.dart';
import 'package:mc_ds_layout/mc_ds_layout.dart';
import 'package:mc_ds_media/mc_ds_media.dart';
import 'package:mc_ds_navigation/mc_ds_navigation.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:mc_media/mc_media.dart';

/// Key of the preview's title (the volume's title), for tests.
const volumePreviewTitleKey = ValueKey<String>(
  'library_collections.preview.title',
);

/// Key of the preview's volume art, for tests.
const volumePreviewArtKey = ValueKey<String>('library_collections.preview.art');

/// The in-flow preview of one volume (a flow page, not a route): its art,
/// its title and its actions, each of which leaves the feature. The
/// flow keys it by the volume's id, so another volume gets a new page
/// and blocs.
class VolumePreviewPage extends StatelessWidget {
  const VolumePreviewPage({required this.volume, super.key});

  /// The flow state's selection.
  final Volume volume;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => context.di<VolumePreviewBloc>(parameter: volume),
      child: const _VolumePreviewContent(),
    );
  }
}

class _VolumePreviewContent extends StatelessWidget {
  const _VolumePreviewContent();

  @override
  Widget build(BuildContext context) {
    final l10n = LibraryCollectionsL10n.of(context);
    return BlocBuilder<VolumePreviewBloc, Volume>(
      builder: (context, volume) => Scaffold(
        appBar: McAppBar(
          title: volume.title,
          titleKey: volumePreviewTitleKey,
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
                    key: volumePreviewArtKey,
                    image: volume.cover,
                    variant: ImageVariant.portraitLarge,
                  ),
                  const McGap.lg(),
                  McButton(
                    label: l10n.libraryCollectionsPreviewOpenDetails,
                    expand: true,
                    onPressed: () => context.read<VolumePreviewBloc>().add(
                      const VolumePreviewEvent.openDetails(),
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
