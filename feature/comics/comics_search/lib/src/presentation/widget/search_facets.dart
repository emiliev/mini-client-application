import 'package:comics_search/src/domain/model/issue_facets.dart';
import 'package:comics_search/src/l10n/comics_search_l10n.dart';
import 'package:comics_search/src/presentation/bloc/comics_search_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_inputs/mc_ds_inputs.dart';
import 'package:mc_ds_layout/mc_ds_layout.dart';

/// Key of the sort chips, for tests.
const searchSortKey = ValueKey<String>('comics_search.facets.sort');

/// The facets over the results: how to sort. The group is one scrolling row,
/// so a long list of chips and a large text size never overflow. A choice
/// goes to the bloc, which searches the same query again from the first
/// page.
class SearchFacets extends StatelessWidget {
  const SearchFacets({required this.facets, super.key});

  final IssueFacets facets;

  @override
  Widget build(BuildContext context) {
    final l10n = ComicsSearchL10n.of(context);
    final bloc = context.read<ComicsSearchBloc>();
    String sortLabel(IssueSort sort) => switch (sort) {
      IssueSort.titleAscending => l10n.comicsSearchSortTitleAscending,
      IssueSort.titleDescending => l10n.comicsSearchSortTitleDescending,
    };
    return Semantics(
      container: true,
      label: l10n.comicsSearchSortLabel,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: McInsets.horizontal,
        child: McChipGroup<IssueSort>.single(
          key: searchSortKey,
          options: [
            for (final sort in IssueSort.values)
              McChipOption(value: sort, label: sortLabel(sort)),
          ],
          selected: facets.sort,
          onChanged: (picked) => bloc.add(
            ComicsSearchEvent.sortChanged(picked ?? IssueSort.titleAscending),
          ),
        ),
      ),
    );
  }
}
