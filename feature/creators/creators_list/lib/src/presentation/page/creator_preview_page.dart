// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:creators_list/src/domain/model/creator.dart';
import 'package:creators_list/src/l10n/creators_list_l10n.dart';
import 'package:creators_list/src/presentation/bloc/creator_preview_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_buttons/mc_ds_buttons.dart';
import 'package:mc_ds_layout/mc_ds_layout.dart';
import 'package:mc_ds_media/mc_ds_media.dart';
import 'package:mc_ds_navigation/mc_ds_navigation.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:mc_media/mc_media.dart';

/// Key of the preview's title (the creator's name), for tests.
const creatorPreviewTitleKey = ValueKey<String>(
  'creators_list.preview.title',
);

/// Key of the preview's creator art, for tests.
const creatorPreviewArtKey = ValueKey<String>('creators_list.preview.art');

/// The in-flow preview of one creator (a flow page, not a route): its art,
/// its name and its actions, each of which leaves the feature. The
/// flow keys it by the creator's id, so another creator gets a new page
/// and blocs.
class CreatorPreviewPage extends StatelessWidget {
  const CreatorPreviewPage({required this.creator, super.key});

  /// The flow state's selection.
  final Creator creator;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => context.di<CreatorPreviewBloc>(parameter: creator),
      child: const _CreatorPreviewContent(),
    );
  }
}

class _CreatorPreviewContent extends StatelessWidget {
  const _CreatorPreviewContent();

  @override
  Widget build(BuildContext context) {
    final l10n = CreatorsListL10n.of(context);
    return BlocBuilder<CreatorPreviewBloc, Creator>(
      builder: (context, creator) => Scaffold(
        appBar: McAppBar(
          title: creator.name,
          titleKey: creatorPreviewTitleKey,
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
                    key: creatorPreviewArtKey,
                    image: creator.portrait,
                    variant: ImageVariant.portraitLarge,
                  ),
                  const McGap.lg(),
                  McButton(
                    label: l10n.creatorsListPreviewOpenDetails,
                    expand: true,
                    onPressed: () => context.read<CreatorPreviewBloc>().add(
                      const CreatorPreviewEvent.openDetails(),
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
