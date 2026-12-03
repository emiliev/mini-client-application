// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:characters_appearances/src/domain/model/appearance.dart';
import 'package:characters_appearances/src/l10n/characters_appearances_l10n.dart';
import 'package:characters_appearances/src/presentation/bloc/appearance_preview_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_buttons/mc_ds_buttons.dart';
import 'package:mc_ds_layout/mc_ds_layout.dart';
import 'package:mc_ds_media/mc_ds_media.dart';
import 'package:mc_ds_navigation/mc_ds_navigation.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:mc_media/mc_media.dart';

/// Key of the preview's title (the appearance's title), for tests.
const appearancePreviewTitleKey = ValueKey<String>(
  'characters_appearances.preview.title',
);

/// Key of the preview's appearance art, for tests.
const appearancePreviewArtKey = ValueKey<String>(
  'characters_appearances.preview.art',
);

/// The in-flow preview of one appearance (a flow page, not a route): its art,
/// its title and its actions, each of which leaves the feature. The
/// flow keys it by the appearance's id, so another appearance gets a new page
/// and blocs.
class AppearancePreviewPage extends StatelessWidget {
  const AppearancePreviewPage({required this.appearance, super.key});

  /// The flow state's selection.
  final Appearance appearance;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          context.di<AppearancePreviewBloc>(parameter: appearance),
      child: const _AppearancePreviewContent(),
    );
  }
}

class _AppearancePreviewContent extends StatelessWidget {
  const _AppearancePreviewContent();

  @override
  Widget build(BuildContext context) {
    final l10n = CharactersAppearancesL10n.of(context);
    return BlocBuilder<AppearancePreviewBloc, Appearance>(
      builder: (context, appearance) => Scaffold(
        appBar: McAppBar(
          title: appearance.title,
          titleKey: appearancePreviewTitleKey,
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
                    key: appearancePreviewArtKey,
                    image: appearance.cover,
                    variant: ImageVariant.portraitLarge,
                  ),
                  const McGap.lg(),
                  McButton(
                    label: l10n.charactersAppearancesPreviewOpenDetails,
                    expand: true,
                    onPressed: () => context.read<AppearancePreviewBloc>().add(
                      const AppearancePreviewEvent.openDetails(),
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
