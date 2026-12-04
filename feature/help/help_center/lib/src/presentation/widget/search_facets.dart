import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:help_center/src/domain/model/topic_facets.dart';
import 'package:help_center/src/l10n/help_center_l10n.dart';
import 'package:help_center/src/presentation/bloc/help_center_bloc.dart';
import 'package:mc_ds_inputs/mc_ds_inputs.dart';
import 'package:mc_ds_layout/mc_ds_layout.dart';

/// Key of the sort chips, for tests.
const searchSortKey = ValueKey<String>('help_center.facets.sort');

/// The facets over the results: how to sort. The group is one scrolling row,
/// so a long list of chips and a large text size never overflow. A choice
/// goes to the bloc, which searches the same query again from the first
/// page.
class SearchFacets extends StatelessWidget {
  const SearchFacets({required this.facets, super.key});

  final TopicFacets facets;

  @override
  Widget build(BuildContext context) {
    final l10n = HelpCenterL10n.of(context);
    final bloc = context.read<HelpCenterBloc>();
    String sortLabel(TopicSort sort) => switch (sort) {
      TopicSort.titleAscending => l10n.helpCenterSortTitleAscending,
      TopicSort.titleDescending => l10n.helpCenterSortTitleDescending,
    };
    return Semantics(
      container: true,
      label: l10n.helpCenterSortLabel,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: McInsets.horizontal,
        child: McChipGroup<TopicSort>.single(
          key: searchSortKey,
          options: [
            for (final sort in TopicSort.values)
              McChipOption(value: sort, label: sortLabel(sort)),
          ],
          selected: facets.sort,
          onChanged: (picked) => bloc.add(
            HelpCenterEvent.sortChanged(picked ?? TopicSort.titleAscending),
          ),
        ),
      ),
    );
  }
}
