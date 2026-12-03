// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_cards/mc_ds_cards.dart';
import 'package:stories_list/src/domain/model/story.dart';
import 'package:stories_list/src/presentation/bloc/stories_list_bloc.dart';

/// One story in the grid: its title and bundled art on a media card.
/// A tap dispatches an event; only the bloc changes the flow (plan 01 §4.1).
class StoryTile extends StatelessWidget {
  const StoryTile({required this.story, super.key});

  final Story story;

  @override
  Widget build(BuildContext context) => McMediaCard(
    title: story.title,
    image: story.cover,
    onTap: () => context.read<StoriesListBloc>().add(
      StoriesListEvent.preview(story),
    ),
  );
}
