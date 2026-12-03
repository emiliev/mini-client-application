import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_inputs/mc_ds_inputs.dart';
import 'package:mc_ds_layout/mc_ds_layout.dart';
import 'package:series_search/src/domain/model/run_facets.dart';
import 'package:series_search/src/l10n/series_search_l10n.dart';
import 'package:series_search/src/presentation/bloc/series_search_bloc.dart';

/// Key of the sort chips, for tests.
const searchSortKey = ValueKey<String>('series_search.facets.sort');

/// The facets over the results: how to sort. The group is one scrolling row,
/// so a long list of chips and a large text size never overflow. A choice
/// goes to the bloc, which searches the same query again from the first
/// page.
class SearchFacets extends StatelessWidget {
  const SearchFacets({required this.facets, super.key});

  final RunFacets facets;

  @override
  Widget build(BuildContext context) {
    final l10n = SeriesSearchL10n.of(context);
    final bloc = context.read<SeriesSearchBloc>();
    String sortLabel(RunSort sort) => switch (sort) {
      RunSort.titleAscending => l10n.seriesSearchSortTitleAscending,
      RunSort.titleDescending => l10n.seriesSearchSortTitleDescending,
    };
    return Semantics(
      container: true,
      label: l10n.seriesSearchSortLabel,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: McInsets.horizontal,
        child: McChipGroup<RunSort>.single(
          key: searchSortKey,
          options: [
            for (final sort in RunSort.values)
              McChipOption(value: sort, label: sortLabel(sort)),
          ],
          selected: facets.sort,
          onChanged: (picked) => bloc.add(
            SeriesSearchEvent.sortChanged(picked ?? RunSort.titleAscending),
          ),
        ),
      ),
    );
  }
}
