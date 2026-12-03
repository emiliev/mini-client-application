import 'package:creators_search/src/domain/model/creator_facets.dart';
import 'package:creators_search/src/l10n/creators_search_l10n.dart';
import 'package:creators_search/src/presentation/bloc/creators_search_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_inputs/mc_ds_inputs.dart';
import 'package:mc_ds_layout/mc_ds_layout.dart';

/// Key of the sort chips, for tests.
const searchSortKey = ValueKey<String>('creators_search.facets.sort');

/// The facets over the results: how to sort. The group is one scrolling row,
/// so a long list of chips and a large text size never overflow. A choice
/// goes to the bloc, which searches the same query again from the first
/// page.
class SearchFacets extends StatelessWidget {
  const SearchFacets({required this.facets, super.key});

  final CreatorFacets facets;

  @override
  Widget build(BuildContext context) {
    final l10n = CreatorsSearchL10n.of(context);
    final bloc = context.read<CreatorsSearchBloc>();
    String sortLabel(CreatorSort sort) => switch (sort) {
      CreatorSort.nameAscending => l10n.creatorsSearchSortNameAscending,
      CreatorSort.nameDescending => l10n.creatorsSearchSortNameDescending,
    };
    return Semantics(
      container: true,
      label: l10n.creatorsSearchSortLabel,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: McInsets.horizontal,
        child: McChipGroup<CreatorSort>.single(
          key: searchSortKey,
          options: [
            for (final sort in CreatorSort.values)
              McChipOption(value: sort, label: sortLabel(sort)),
          ],
          selected: facets.sort,
          onChanged: (picked) => bloc.add(
            CreatorsSearchEvent.sortChanged(
              picked ?? CreatorSort.nameAscending,
            ),
          ),
        ),
      ),
    );
  }
}
