import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_inputs/mc_ds_inputs.dart';
import 'package:mc_ds_layout/mc_ds_layout.dart';
import 'package:stories_search/src/domain/model/story_facets.dart';
import 'package:stories_search/src/l10n/stories_search_l10n.dart';
import 'package:stories_search/src/presentation/bloc/stories_search_bloc.dart';

/// Key of the sort chips, for tests.
const searchSortKey = ValueKey<String>('stories_search.facets.sort');

/// The facets over the results: how to sort. The group is one scrolling row,
/// so a long list of chips and a large text size never overflow. A choice
/// goes to the bloc, which searches the same query again from the first
/// page.
class SearchFacets extends StatelessWidget {
  const SearchFacets({required this.facets, super.key});

  final StoryFacets facets;

  @override
  Widget build(BuildContext context) {
    final l10n = StoriesSearchL10n.of(context);
    final bloc = context.read<StoriesSearchBloc>();
    String sortLabel(StorySort sort) => switch (sort) {
      StorySort.titleAscending => l10n.storiesSearchSortTitleAscending,
      StorySort.titleDescending => l10n.storiesSearchSortTitleDescending,
    };
    return Semantics(
      container: true,
      label: l10n.storiesSearchSortLabel,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: McInsets.horizontal,
        child: McChipGroup<StorySort>.single(
          key: searchSortKey,
          options: [
            for (final sort in StorySort.values)
              McChipOption(value: sort, label: sortLabel(sort)),
          ],
          selected: facets.sort,
          onChanged: (picked) => bloc.add(
            StoriesSearchEvent.sortChanged(picked ?? StorySort.titleAscending),
          ),
        ),
      ),
    );
  }
}
