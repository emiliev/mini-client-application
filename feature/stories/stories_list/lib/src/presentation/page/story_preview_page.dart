// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_buttons/mc_ds_buttons.dart';
import 'package:mc_ds_layout/mc_ds_layout.dart';
import 'package:mc_ds_media/mc_ds_media.dart';
import 'package:mc_ds_navigation/mc_ds_navigation.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:mc_media/mc_media.dart';
import 'package:stories_list/src/domain/model/story.dart';
import 'package:stories_list/src/l10n/stories_list_l10n.dart';
import 'package:stories_list/src/presentation/bloc/story_preview_bloc.dart';

/// Key of the preview's title (the story's title), for tests.
const storyPreviewTitleKey = ValueKey<String>(
  'stories_list.preview.title',
);

/// Key of the preview's story art, for tests.
const storyPreviewArtKey = ValueKey<String>('stories_list.preview.art');

/// The in-flow preview of one story (a flow page, not a route): its art,
/// its title and its actions, each of which leaves the feature. The
/// flow keys it by the story's id, so another story gets a new page
/// and blocs.
class StoryPreviewPage extends StatelessWidget {
  const StoryPreviewPage({required this.story, super.key});

  /// The flow state's selection.
  final Story story;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => context.di<StoryPreviewBloc>(parameter: story),
      child: const _StoryPreviewContent(),
    );
  }
}

class _StoryPreviewContent extends StatelessWidget {
  const _StoryPreviewContent();

  @override
  Widget build(BuildContext context) {
    final l10n = StoriesListL10n.of(context);
    return BlocBuilder<StoryPreviewBloc, Story>(
      builder: (context, story) => Scaffold(
        appBar: McAppBar(
          title: story.title,
          titleKey: storyPreviewTitleKey,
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
                    key: storyPreviewArtKey,
                    image: story.cover,
                    variant: ImageVariant.portraitLarge,
                  ),
                  const McGap.lg(),
                  McButton(
                    label: l10n.storiesListPreviewOpenDetails,
                    expand: true,
                    onPressed: () => context.read<StoryPreviewBloc>().add(
                      const StoryPreviewEvent.openDetails(),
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
