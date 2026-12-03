import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_media/mc_ds_media.dart';
import 'package:mc_media/mc_media.dart';
import 'package:stories_search/src/domain/model/story.dart';
import 'package:stories_search/src/presentation/bloc/stories_search_bloc.dart';

/// A result's thumbnail, portrait (3:4).
const double storyResultArtWidth = 36;
const double storyResultArtHeight = 48;

/// The key of [story]'s row, for tests: `stories_search.result.<id>`.
ValueKey<String> storyResultKey(Story story) =>
    ValueKey<String>('stories_search.result.${story.id.value}');

/// One result: its art and its title. A tap hands it over to the app
/// (through the bloc).
class StoryResultTile extends StatelessWidget {
  const StoryResultTile({required this.story, super.key});

  final Story story;

  @override
  Widget build(BuildContext context) => ListTile(
    key: storyResultKey(story),
    leading: McImage(
      image: story.cover,
      variant: ImageVariant.portraitSmall,
      width: storyResultArtWidth,
      height: storyResultArtHeight,
    ),
    title: Text(story.title),
    trailing: const Icon(Icons.chevron_right),
    onTap: () => context.read<StoriesSearchBloc>().add(
      StoriesSearchEvent.open(story.id),
    ),
  );
}
