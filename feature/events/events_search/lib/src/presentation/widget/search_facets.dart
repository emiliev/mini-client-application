import 'package:events_search/src/domain/model/event_facets.dart';
import 'package:events_search/src/l10n/events_search_l10n.dart';
import 'package:events_search/src/presentation/bloc/events_search_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_inputs/mc_ds_inputs.dart';
import 'package:mc_ds_layout/mc_ds_layout.dart';

/// Key of the sort chips, for tests.
const searchSortKey = ValueKey<String>('events_search.facets.sort');

/// The facets over the results: how to sort. The group is one scrolling row,
/// so a long list of chips and a large text size never overflow. A choice
/// goes to the bloc, which searches the same query again from the first
/// page.
class SearchFacets extends StatelessWidget {
  const SearchFacets({required this.facets, super.key});

  final EventFacets facets;

  @override
  Widget build(BuildContext context) {
    final l10n = EventsSearchL10n.of(context);
    final bloc = context.read<EventsSearchBloc>();
    String sortLabel(EventSort sort) => switch (sort) {
      EventSort.nameAscending => l10n.eventsSearchSortNameAscending,
      EventSort.nameDescending => l10n.eventsSearchSortNameDescending,
    };
    return Semantics(
      container: true,
      label: l10n.eventsSearchSortLabel,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: McInsets.horizontal,
        child: McChipGroup<EventSort>.single(
          key: searchSortKey,
          options: [
            for (final sort in EventSort.values)
              McChipOption(value: sort, label: sortLabel(sort)),
          ],
          selected: facets.sort,
          onChanged: (picked) => bloc.add(
            EventsSearchEvent.sortChanged(picked ?? EventSort.nameAscending),
          ),
        ),
      ),
    );
  }
}
