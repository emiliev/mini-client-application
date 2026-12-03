// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_buttons/mc_ds_buttons.dart';
import 'package:mc_ds_layout/mc_ds_layout.dart';
import 'package:mc_ds_media/mc_ds_media.dart';
import 'package:mc_ds_navigation/mc_ds_navigation.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:mc_media/mc_media.dart';
import 'package:stories_arcs/src/domain/model/arc.dart';
import 'package:stories_arcs/src/l10n/stories_arcs_l10n.dart';
import 'package:stories_arcs/src/presentation/bloc/arc_preview_bloc.dart';

/// Key of the preview's title (the arc's name), for tests.
const arcPreviewTitleKey = ValueKey<String>(
  'stories_arcs.preview.title',
);

/// Key of the preview's arc art, for tests.
const arcPreviewArtKey = ValueKey<String>('stories_arcs.preview.art');

/// The in-flow preview of one arc (a flow page, not a route): its art,
/// its name and its actions, each of which leaves the feature. The
/// flow keys it by the arc's id, so another arc gets a new page
/// and blocs.
class ArcPreviewPage extends StatelessWidget {
  const ArcPreviewPage({required this.arc, super.key});

  /// The flow state's selection.
  final Arc arc;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => context.di<ArcPreviewBloc>(parameter: arc),
      child: const _ArcPreviewContent(),
    );
  }
}

class _ArcPreviewContent extends StatelessWidget {
  const _ArcPreviewContent();

  @override
  Widget build(BuildContext context) {
    final l10n = StoriesArcsL10n.of(context);
    return BlocBuilder<ArcPreviewBloc, Arc>(
      builder: (context, arc) => Scaffold(
        appBar: McAppBar(
          title: arc.name,
          titleKey: arcPreviewTitleKey,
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
                    key: arcPreviewArtKey,
                    image: arc.banner,
                    variant: ImageVariant.portraitLarge,
                  ),
                  const McGap.lg(),
                  McButton(
                    label: l10n.storiesArcsPreviewOpenDetails,
                    expand: true,
                    onPressed: () => context.read<ArcPreviewBloc>().add(
                      const ArcPreviewEvent.openDetails(),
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
